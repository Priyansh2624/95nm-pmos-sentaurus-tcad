math coord.ucs
line x location= 0.0 spacing= 1.0<nm> tag= SiTop	# Declare initial grid
line x location= 95.0<nm> spacing= 10.0<nm>
line x location= 0.5<um> spacing= 50.0<nm> tag= SiBottom
line y location= 0.0 spacing= 50.0<nm> tag= Mid
line y location= 0.80<um> spacing= 50.0<nm> tag= Right
region Silicon xlo= SiTop xhi= SiBottom ylo= Mid yhi= Right   	#Silicon region declaration
init concentration= 5e17<cm-3> field= Arsenic	#Doping body
AdvancedCalibration
pdbSet Grid NativeLayerThickness 1e-7
pdbSet Oxide Grid perp.add.dist 1e-7
deposit material= {Oxide} type= isotropic thickness=5.0<nm>	#oxide deposition
deposit material= {PolySilicon} type= anisotropic time= 1 rate= {0.18}
mask name= gate_mask left=-1 right= 47.5<nm>
etch material= {PolySilicon} type= anisotropic time= 1 rate= {0.2} mask= gate_mask
etch material= {Oxide} type= anisotropic time= 1 rate= {0.1}	#etching
struct tdr= pmos1  				 # PolyGate
refinebox Silicon min= {0.0 0.0} max= {0.2 0.0475} xrefine= {0.02 0.02 0.02} yrefine= {0.02 0.02 0.02} add
grid remesh

implant Boron dose= 1e20<cm-2> energy=0.15<keV> tilt=7<degree> rotation=0<degree>
#Doping source and drain regions
deposit material= {Nitride} type= isotropic time= 1 rate= {0.06}		 # Spacer
etch material= {Nitride} type= anisotropic time=1 rate= {0.084}
struct tdr= pmos3

diffuse temperature= 700<C> time= 5.0<s>		#Annealing
struct tdr= pmos_diffuse

deposit material= {Aluminium} type= isotropic time= 1 rate= {0.03}	#contact deposition
mask name= contacts_mask left= 0.6<um> right= 0.7<um>
etch material= {Aluminium} type= anisotropic time= 1 rate= {0.25} mask= contacts_mask
struct tdr= pmos4 ;

transform reflect left
contact name="body" bottom Silicon
contact name="source" box Aluminium xlo=-0.04 xhi= 0.04 ylo= -0.8 yhi= -0.55
contact name="drain" box Aluminium xlo=-0.04 xhi= 0.04 ylo= 0.55 yhi= 0.8
contact name="gate" box PolySilicon xlo=-0.3 xhi= 0.04 ylo= -0.6 yhi= 0.6
struct tdr= pmos_final  				# Final structure
exit
