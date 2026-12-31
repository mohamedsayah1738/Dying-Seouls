"""No network or Blender required. Run with python -B selftest.py."""
import json, unittest, tempfile
from pathlib import Path
from validate import evaluate,trace,digest,generic,finish

class Checks(unittest.TestCase):
    def setUp(self):
        self.tmp=tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.dir=Path(self.tmp.name)
        self.rows=[dict(t=i*.05,foot=[0,0,0],p=[i,0],q=[1,0,0,0],motion=1,plant=int(i>0),hip=i) for i in range(5)]
        self.log={'checks':[],'inputs':{}}
    def check(self,kind,field,**args):
        return evaluate(self.rows,trace(self.rows,.051),dict(kind=kind,field=field,**args))['violations']
    def test_drift(self):
        self.rows[-1]['foot'][0]=.031
        self.assertEqual(self.check('drift','foot',max=.03),1)
        self.assertEqual(self.check('drift','foot',max=.03,window=[0,.15]),0)
    def test_quaternion_sign(self):
        self.rows[1]['q'][0]=-1
        self.assertEqual(self.check('angular_rate','q',max=1),0)
        self.rows[-1]['q']=[0,0,1,0]
        self.assertEqual(self.check('angular_rate','q',max=1800),1)
    def test_sinking(self):
        self.rows[1]['hip']=-.05
        self.assertEqual(self.check('range','hip',min=-.02),1)
        self.assertEqual(self.check('drop','hip',max=.02),1)
    def test_screen_hold(self):
        kw=dict(epsilon=.01,driver='motion',min_motion=.1,max=.12)
        self.assertEqual(self.check('hold','foot',**kw),2)
        self.assertEqual(self.check('hold','p',**kw),0)
        for r in self.rows:r['motion']=0
        with self.assertRaises(ValueError):self.check('hold','foot',**kw)
    def test_speed(self):
        self.assertEqual(self.check('speed','p',min=19.99,max=20.01),0)
    def test_data(self):
        for value in (0,-1,.099,float('nan')):
            self.rows[1]['t']=value
            with self.assertRaises(ValueError):trace(self.rows,.051)
    def test_bad_vectors(self):
        self.rows[-1]['q']=[0]*4
        with self.assertRaises(ValueError):self.check('angular_rate','q',max=90)
        self.rows[0]['foot']=[0,0]
        with self.assertRaises(ValueError):self.check('drift','foot',max=.03)
    def run_profile(self,mode=''):
        def file(name,rows):
            path=self.dir/name
            path.write_text(json.dumps(rows))
            return {'file':name,'sha256':digest(path)}
        cand=file('case.json',self.rows)
        ref=file('reference.json',[{'t':.025,'p':[.5,0]},{'t':.125,'p':[2.5,0] if mode!='mismatch' else [3,0]}])
        c=dict(id='one',conditions='test',source='synthetic',**cand,max_gap=.051,
               checks=[dict(kind='range',field='hip',min=0)],
               compare=[dict(**ref,reference='control',max_gap=.11,field='p',offset=0,max=.01)],
               events=[dict(field='plant',threshold=1,expected=.05 if mode!='late' else .15,tolerance=.01,reference='control')])
        p=dict(movement='test',candidate='fixture',required=['one'],cases=[c],artifact=ref['file'],sha256=ref['sha256'])
        if mode=='missing':p['required'].append('two')
        if mode=='hash':c['sha256']='0'*64
        if mode=='changed':p['protected']=[dict(file='case.json',baseline_sha256='0'*64)]
        if mode=='field':c['checks'][0]['field']='missing'
        if mode=='nan':c['checks'][0]['max']=float('nan')
        if mode=='unknown':c['events'][0]['window']=[0,.01]
        if mode=='empty':c['checks']=[]
        if mode=='badtime':c['checks'][0]['window']=[-.1,.3]
        path=self.dir/'profile.json'
        path.write_text(json.dumps(p))
        generic(self.log,path)
        return finish(self.log,self.dir)
    def test_good(self):self.assertEqual(self.run_profile(),0)
    def test_mismatch(self):self.assertEqual(self.run_profile('mismatch'),1)
    def test_protected(self):self.assertEqual(self.run_profile('changed'),1)
    def test_event(self):self.assertEqual(self.run_profile('late'),1)
    def test_absence(self):self.assertEqual(self.run_profile('missing'),2)
    def test_hash(self):self.assertEqual(self.run_profile('hash'),2)
    def test_missing_field(self):self.assertEqual(self.run_profile('field'),2)
    def test_bad_window(self):self.assertEqual(self.run_profile('badtime'),2)
    def test_invalid_limit(self):
        with self.assertRaises(ValueError):self.run_profile('nan')
    def test_unrecognized_event_option(self):self.assertEqual(self.run_profile('unknown'),2)
    def test_empty_checks(self):self.assertEqual(self.run_profile('empty'),2)

if __name__=='__main__':unittest.main()
