<?xml version="1.0" encoding="utf-8"?>
<!DOCTYPE eagle SYSTEM "eagle.dtd">
<eagle version="9.7.0">
<drawing>
<settings>
<setting alwaysvectorfont="no"/>
<setting verticaltext="up"/>
</settings>
<grid distance="0.1" unitdist="inch" unit="inch" style="lines" multiple="1" display="no" altdistance="0.01" altunitdist="inch" altunit="inch"/>
<layers>
<layer number="1" name="Top" color="4" fill="1" visible="no" active="no"/>
<layer number="2" name="Route2" color="16" fill="1" visible="no" active="no"/>
<layer number="3" name="Route3" color="17" fill="1" visible="no" active="no"/>
<layer number="4" name="Route4" color="18" fill="1" visible="no" active="no"/>
<layer number="5" name="Route5" color="19" fill="1" visible="no" active="no"/>
<layer number="6" name="Route6" color="25" fill="1" visible="no" active="no"/>
<layer number="7" name="Route7" color="26" fill="1" visible="no" active="no"/>
<layer number="8" name="Route8" color="27" fill="1" visible="no" active="no"/>
<layer number="9" name="Route9" color="28" fill="1" visible="no" active="no"/>
<layer number="10" name="Route10" color="29" fill="1" visible="no" active="no"/>
<layer number="11" name="Route11" color="30" fill="1" visible="no" active="no"/>
<layer number="12" name="Route12" color="20" fill="1" visible="no" active="no"/>
<layer number="13" name="Route13" color="21" fill="1" visible="no" active="no"/>
<layer number="14" name="Route14" color="22" fill="1" visible="no" active="no"/>
<layer number="15" name="Route15" color="23" fill="1" visible="no" active="no"/>
<layer number="16" name="Bottom" color="1" fill="1" visible="no" active="no"/>
<layer number="17" name="Pads" color="2" fill="1" visible="no" active="no"/>
<layer number="18" name="Vias" color="2" fill="1" visible="no" active="no"/>
<layer number="19" name="Unrouted" color="6" fill="1" visible="no" active="no"/>
<layer number="20" name="Dimension" color="24" fill="1" visible="no" active="no"/>
<layer number="21" name="tPlace" color="7" fill="1" visible="no" active="no"/>
<layer number="22" name="bPlace" color="7" fill="1" visible="no" active="no"/>
<layer number="23" name="tOrigins" color="15" fill="1" visible="no" active="no"/>
<layer number="24" name="bOrigins" color="15" fill="1" visible="no" active="no"/>
<layer number="25" name="tNames" color="7" fill="1" visible="no" active="no"/>
<layer number="26" name="bNames" color="7" fill="1" visible="no" active="no"/>
<layer number="27" name="tValues" color="7" fill="1" visible="no" active="no"/>
<layer number="28" name="bValues" color="7" fill="1" visible="no" active="no"/>
<layer number="29" name="tStop" color="7" fill="3" visible="no" active="no"/>
<layer number="30" name="bStop" color="7" fill="6" visible="no" active="no"/>
<layer number="31" name="tCream" color="7" fill="4" visible="no" active="no"/>
<layer number="32" name="bCream" color="7" fill="5" visible="no" active="no"/>
<layer number="33" name="tFinish" color="6" fill="3" visible="no" active="no"/>
<layer number="34" name="bFinish" color="6" fill="6" visible="no" active="no"/>
<layer number="35" name="tGlue" color="7" fill="4" visible="no" active="no"/>
<layer number="36" name="bGlue" color="7" fill="5" visible="no" active="no"/>
<layer number="37" name="tTest" color="7" fill="1" visible="no" active="no"/>
<layer number="38" name="bTest" color="7" fill="1" visible="no" active="no"/>
<layer number="39" name="tKeepout" color="4" fill="11" visible="no" active="no"/>
<layer number="40" name="bKeepout" color="1" fill="11" visible="no" active="no"/>
<layer number="41" name="tRestrict" color="4" fill="10" visible="no" active="no"/>
<layer number="42" name="bRestrict" color="1" fill="10" visible="no" active="no"/>
<layer number="43" name="vRestrict" color="2" fill="10" visible="no" active="no"/>
<layer number="44" name="Drills" color="7" fill="1" visible="no" active="no"/>
<layer number="45" name="Holes" color="7" fill="1" visible="no" active="no"/>
<layer number="46" name="Milling" color="3" fill="1" visible="no" active="no"/>
<layer number="47" name="Measures" color="7" fill="1" visible="no" active="no"/>
<layer number="48" name="Document" color="7" fill="1" visible="no" active="no"/>
<layer number="49" name="Reference" color="7" fill="1" visible="no" active="no"/>
<layer number="51" name="tDocu" color="7" fill="1" visible="no" active="no"/>
<layer number="52" name="bDocu" color="7" fill="1" visible="no" active="no"/>
<layer number="88" name="SimResults" color="9" fill="1" visible="yes" active="yes"/>
<layer number="89" name="SimProbes" color="9" fill="1" visible="yes" active="yes"/>
<layer number="90" name="Modules" color="5" fill="1" visible="yes" active="yes"/>
<layer number="91" name="Nets" color="2" fill="1" visible="yes" active="yes"/>
<layer number="92" name="Busses" color="1" fill="1" visible="yes" active="yes"/>
<layer number="93" name="Pins" color="2" fill="1" visible="no" active="yes"/>
<layer number="94" name="Symbols" color="4" fill="1" visible="yes" active="yes"/>
<layer number="95" name="Names" color="7" fill="1" visible="yes" active="yes"/>
<layer number="96" name="Values" color="7" fill="1" visible="yes" active="yes"/>
<layer number="97" name="Info" color="7" fill="1" visible="yes" active="yes"/>
<layer number="98" name="Guide" color="6" fill="1" visible="yes" active="yes"/>
<layer number="255" name="Undefined" color="7" fill="1" visible="yes" active="yes"/>
</layers>
<schematic xreflabel="%F%N/%S.%C%R" xrefpart="/%S.%C%R">
<libraries>
<library name="Connector" urn="urn:adsk.eagle:library:16378166">
<description>Pin Headers |Terminal blocks | D-Sub | Backplane | FFC/FPC | Socket</description>
<packages>
<package name="1X07" urn="urn:adsk.eagle:footprint:47493516/11" library_version="65">
<description>Pin Header</description>
<pad name="1" x="-7.62" y="0" drill="1.016" shape="octagon" first="yes"/>
<pad name="2" x="-5.08" y="0" drill="1.016" shape="octagon"/>
<pad name="3" x="-2.54" y="0" drill="1.016" shape="octagon"/>
<pad name="4" x="0" y="0" drill="1.016" shape="octagon"/>
<pad name="5" x="2.54" y="0" drill="1.016" shape="octagon"/>
<pad name="6" x="5.08" y="0" drill="1.016" shape="octagon"/>
<pad name="7" x="7.62" y="0" drill="1.016" shape="octagon"/>
<wire x1="4.445" y1="1.27" x2="5.715" y2="1.27" width="0.1" layer="51"/>
<wire x1="5.715" y1="1.27" x2="6.35" y2="0.635" width="0.1" layer="51"/>
<wire x1="6.35" y1="0.635" x2="6.35" y2="-0.635" width="0.1" layer="51"/>
<wire x1="6.35" y1="-0.635" x2="5.715" y2="-1.27" width="0.1" layer="51"/>
<wire x1="1.27" y1="0.635" x2="1.905" y2="1.27" width="0.1" layer="51"/>
<wire x1="1.905" y1="1.27" x2="3.175" y2="1.27" width="0.1" layer="51"/>
<wire x1="3.175" y1="1.27" x2="3.81" y2="0.635" width="0.1" layer="51"/>
<wire x1="3.81" y1="0.635" x2="3.81" y2="-0.635" width="0.1" layer="51"/>
<wire x1="3.81" y1="-0.635" x2="3.175" y2="-1.27" width="0.1" layer="51"/>
<wire x1="3.175" y1="-1.27" x2="1.905" y2="-1.27" width="0.1" layer="51"/>
<wire x1="1.905" y1="-1.27" x2="1.27" y2="-0.635" width="0.1" layer="51"/>
<wire x1="4.445" y1="1.27" x2="3.81" y2="0.635" width="0.1" layer="51"/>
<wire x1="3.81" y1="-0.635" x2="4.445" y2="-1.27" width="0.1" layer="51"/>
<wire x1="5.715" y1="-1.27" x2="4.445" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-3.175" y1="1.27" x2="-1.905" y2="1.27" width="0.1" layer="51"/>
<wire x1="-1.905" y1="1.27" x2="-1.27" y2="0.635" width="0.1" layer="51"/>
<wire x1="-1.27" y1="0.635" x2="-1.27" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-1.27" y1="-0.635" x2="-1.905" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-1.27" y1="0.635" x2="-0.635" y2="1.27" width="0.1" layer="51"/>
<wire x1="-0.635" y1="1.27" x2="0.635" y2="1.27" width="0.1" layer="51"/>
<wire x1="0.635" y1="1.27" x2="1.27" y2="0.635" width="0.1" layer="51"/>
<wire x1="1.27" y1="0.635" x2="1.27" y2="-0.635" width="0.1" layer="51"/>
<wire x1="1.27" y1="-0.635" x2="0.635" y2="-1.27" width="0.1" layer="51"/>
<wire x1="0.635" y1="-1.27" x2="-0.635" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-0.635" y1="-1.27" x2="-1.27" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-6.35" y1="0.635" x2="-5.715" y2="1.27" width="0.1" layer="51"/>
<wire x1="-5.715" y1="1.27" x2="-4.445" y2="1.27" width="0.1" layer="51"/>
<wire x1="-4.445" y1="1.27" x2="-3.81" y2="0.635" width="0.1" layer="51"/>
<wire x1="-3.81" y1="0.635" x2="-3.81" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-3.81" y1="-0.635" x2="-4.445" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-4.445" y1="-1.27" x2="-5.715" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-5.715" y1="-1.27" x2="-6.35" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-3.175" y1="1.27" x2="-3.81" y2="0.635" width="0.1" layer="51"/>
<wire x1="-3.81" y1="-0.635" x2="-3.175" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-1.905" y1="-1.27" x2="-3.175" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-8.89" y1="0.635" x2="-8.89" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-8.89" y1="0.635" x2="-8.255" y2="1.27" width="0.1" layer="51"/>
<wire x1="-8.255" y1="1.27" x2="-6.985" y2="1.27" width="0.1" layer="51"/>
<wire x1="-6.985" y1="1.27" x2="-6.35" y2="0.635" width="0.1" layer="51"/>
<wire x1="-6.35" y1="0.635" x2="-6.35" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-6.35" y1="-0.635" x2="-6.985" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-6.985" y1="-1.27" x2="-8.255" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-8.255" y1="-1.27" x2="-8.89" y2="-0.635" width="0.1" layer="51"/>
<wire x1="6.35" y1="0.635" x2="6.985" y2="1.27" width="0.1" layer="51"/>
<wire x1="6.985" y1="1.27" x2="8.255" y2="1.27" width="0.1" layer="51"/>
<wire x1="8.255" y1="1.27" x2="8.89" y2="0.635" width="0.1" layer="51"/>
<wire x1="8.89" y1="0.635" x2="8.89" y2="-0.635" width="0.1" layer="51"/>
<wire x1="8.89" y1="-0.635" x2="8.255" y2="-1.27" width="0.1" layer="51"/>
<wire x1="8.255" y1="-1.27" x2="6.985" y2="-1.27" width="0.1" layer="51"/>
<wire x1="6.985" y1="-1.27" x2="6.35" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-8.99" y1="1.37" x2="8.99" y2="1.37" width="0.2" layer="21"/>
<wire x1="8.99" y1="1.37" x2="8.99" y2="-1.37" width="0.2" layer="21"/>
<wire x1="8.99" y1="-1.37" x2="-8.99" y2="-1.37" width="0.2" layer="21"/>
<wire x1="-8.99" y1="-1.37" x2="-8.99" y2="1.37" width="0.2" layer="21"/>
<rectangle x1="4.826" y1="-0.254" x2="5.334" y2="0.254" layer="51"/>
<rectangle x1="2.286" y1="-0.254" x2="2.794" y2="0.254" layer="51"/>
<rectangle x1="-0.254" y1="-0.254" x2="0.254" y2="0.254" layer="51"/>
<rectangle x1="-2.794" y1="-0.254" x2="-2.286" y2="0.254" layer="51"/>
<rectangle x1="-5.334" y1="-0.254" x2="-4.826" y2="0.254" layer="51"/>
<rectangle x1="-7.874" y1="-0.254" x2="-7.366" y2="0.254" layer="51"/>
<rectangle x1="7.366" y1="-0.254" x2="7.874" y2="0.254" layer="51"/>
<text x="0" y="2.54" size="1.27" layer="25" align="center">&gt;NAME</text>
<text x="0" y="-2.54" size="1.27" layer="27" align="center">&gt;VALUE</text>
<polygon width="0.1524" layer="39" pour="solid">
<vertex x="-9.1138" y="-1.4938"/>
<vertex x="9.1138" y="-1.4938"/>
<vertex x="9.1138" y="1.4938"/>
<vertex x="-9.1138" y="1.4938"/>
</polygon>
</package>
<package name="1X07_90" urn="urn:adsk.eagle:footprint:47493514/11" library_version="65">
<description>Pin Header</description>
<pad name="1" x="-7.62" y="-2.77" drill="1.016" shape="octagon" first="yes"/>
<pad name="2" x="-5.08" y="-2.77" drill="1.016" shape="octagon"/>
<pad name="3" x="-2.54" y="-2.77" drill="1.016" shape="octagon"/>
<pad name="4" x="0" y="-2.77" drill="1.016" shape="octagon"/>
<pad name="5" x="2.54" y="-2.77" drill="1.016" shape="octagon"/>
<pad name="6" x="5.08" y="-2.77" drill="1.016" shape="octagon"/>
<pad name="7" x="7.62" y="-2.77" drill="1.016" shape="octagon"/>
<text x="0" y="8.89" size="1.27" layer="25" align="center">&gt;NAME</text>
<text x="0" y="-5.08" size="1.27" layer="27" align="center">&gt;VALUE</text>
<wire x1="-8.89" y1="-1.27" x2="-8.89" y2="1.27" width="0.1" layer="51"/>
<wire x1="-8.89" y1="-1.27" x2="-6.35" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-6.35" y1="-1.27" x2="-6.35" y2="1.27" width="0.1" layer="51"/>
<wire x1="-6.35" y1="1.27" x2="-8.89" y2="1.27" width="0.1" layer="51"/>
<wire x1="-6.35" y1="-1.27" x2="-3.81" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-3.81" y1="-1.27" x2="-3.81" y2="1.27" width="0.1" layer="51"/>
<wire x1="-3.81" y1="1.27" x2="-6.35" y2="1.27" width="0.1" layer="51"/>
<wire x1="-3.81" y1="-1.27" x2="-1.27" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-1.27" y1="-1.27" x2="-1.27" y2="1.27" width="0.1" layer="51"/>
<wire x1="-1.27" y1="1.27" x2="-3.81" y2="1.27" width="0.1" layer="51"/>
<wire x1="-1.27" y1="-1.27" x2="1.27" y2="-1.27" width="0.1" layer="51"/>
<wire x1="1.27" y1="-1.27" x2="1.27" y2="1.27" width="0.1" layer="51"/>
<wire x1="1.27" y1="1.27" x2="-1.27" y2="1.27" width="0.1" layer="51"/>
<wire x1="1.27" y1="-1.27" x2="3.81" y2="-1.27" width="0.1" layer="51"/>
<wire x1="3.81" y1="-1.27" x2="3.81" y2="1.27" width="0.1" layer="51"/>
<wire x1="3.81" y1="1.27" x2="1.27" y2="1.27" width="0.1" layer="51"/>
<wire x1="3.81" y1="-1.27" x2="6.35" y2="-1.27" width="0.1" layer="51"/>
<wire x1="6.35" y1="-1.27" x2="6.35" y2="1.27" width="0.1" layer="51"/>
<wire x1="6.35" y1="1.27" x2="3.81" y2="1.27" width="0.1" layer="51"/>
<wire x1="6.35" y1="-1.27" x2="8.89" y2="-1.27" width="0.1" layer="51"/>
<wire x1="8.89" y1="-1.27" x2="8.89" y2="1.27" width="0.1" layer="51"/>
<wire x1="8.89" y1="1.27" x2="6.35" y2="1.27" width="0.1" layer="51"/>
<wire x1="-8.99" y1="1.37" x2="8.99" y2="1.37" width="0.2" layer="21"/>
<wire x1="8.99" y1="1.37" x2="8.99" y2="-1.37" width="0.2" layer="21"/>
<wire x1="8.99" y1="-1.37" x2="-8.99" y2="-1.37" width="0.2" layer="21"/>
<wire x1="-8.99" y1="-1.37" x2="-8.99" y2="1.37" width="0.2" layer="21"/>
<wire x1="-7.94" y1="7.27" x2="-7.3" y2="7.27" width="0.127" layer="51"/>
<wire x1="-7.3" y1="7.27" x2="-7.3" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-7.3" y1="-3.09" x2="-7.94" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-7.94" y1="-3.09" x2="-7.94" y2="7.27" width="0.127" layer="51"/>
<wire x1="-5.4" y1="7.27" x2="-4.76" y2="7.27" width="0.127" layer="51"/>
<wire x1="-4.76" y1="7.27" x2="-4.76" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-4.76" y1="-3.09" x2="-5.4" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-5.4" y1="-3.09" x2="-5.4" y2="7.27" width="0.127" layer="51"/>
<wire x1="-2.86" y1="7.27" x2="-2.22" y2="7.27" width="0.127" layer="51"/>
<wire x1="-2.22" y1="7.27" x2="-2.22" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-2.22" y1="-3.09" x2="-2.86" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-2.86" y1="-3.09" x2="-2.86" y2="7.27" width="0.127" layer="51"/>
<wire x1="-0.32" y1="7.27" x2="0.32" y2="7.27" width="0.127" layer="51"/>
<wire x1="0.32" y1="7.27" x2="0.32" y2="-3.09" width="0.127" layer="51"/>
<wire x1="0.32" y1="-3.09" x2="-0.32" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-0.32" y1="-3.09" x2="-0.32" y2="7.27" width="0.127" layer="51"/>
<wire x1="2.22" y1="7.27" x2="2.86" y2="7.27" width="0.127" layer="51"/>
<wire x1="2.86" y1="7.27" x2="2.86" y2="-3.09" width="0.127" layer="51"/>
<wire x1="2.86" y1="-3.09" x2="2.22" y2="-3.09" width="0.127" layer="51"/>
<wire x1="2.22" y1="-3.09" x2="2.22" y2="7.27" width="0.127" layer="51"/>
<wire x1="4.76" y1="7.27" x2="5.4" y2="7.27" width="0.127" layer="51"/>
<wire x1="5.4" y1="7.27" x2="5.4" y2="-3.09" width="0.127" layer="51"/>
<wire x1="5.4" y1="-3.09" x2="4.76" y2="-3.09" width="0.127" layer="51"/>
<wire x1="4.76" y1="-3.09" x2="4.76" y2="7.27" width="0.127" layer="51"/>
<wire x1="7.3" y1="7.27" x2="7.94" y2="7.27" width="0.127" layer="51"/>
<wire x1="7.94" y1="7.27" x2="7.94" y2="-3.09" width="0.127" layer="51"/>
<wire x1="7.94" y1="-3.09" x2="7.3" y2="-3.09" width="0.127" layer="51"/>
<wire x1="7.3" y1="-3.09" x2="7.3" y2="7.27" width="0.127" layer="51"/>
<rectangle x1="-7.94" y1="-3.09" x2="-7.3" y2="7.27" layer="51"/>
<rectangle x1="-5.4" y1="-3.09" x2="-4.76" y2="7.27" layer="51"/>
<rectangle x1="-2.86" y1="-3.09" x2="-2.22" y2="7.27" layer="51"/>
<rectangle x1="-0.32" y1="-3.09" x2="0.32" y2="7.27" layer="51"/>
<rectangle x1="2.22" y1="-3.09" x2="2.86" y2="7.27" layer="51"/>
<rectangle x1="4.76" y1="-3.09" x2="5.4" y2="7.27" layer="51"/>
<rectangle x1="7.3" y1="-3.09" x2="7.94" y2="7.27" layer="51"/>
<polygon width="0.1524" layer="39" pour="solid">
<vertex x="-9.1138" y="-3.8238"/>
<vertex x="9.1138" y="-3.8238"/>
<vertex x="9.1138" y="7.5238"/>
<vertex x="-9.1138" y="7.5238"/>
</polygon>
</package>
<package name="1X04" urn="urn:adsk.eagle:footprint:47493541/14" library_version="65">
<description>Pin Header</description>
<pad name="1" x="-3.81" y="0" drill="1.016" shape="octagon" first="yes"/>
<pad name="2" x="-1.27" y="0" drill="1.016" shape="octagon"/>
<pad name="3" x="1.27" y="0" drill="1.016" shape="octagon"/>
<pad name="4" x="3.81" y="0" drill="1.016" shape="octagon"/>
<wire x1="0.635" y1="1.27" x2="1.905" y2="1.27" width="0.1" layer="51"/>
<wire x1="1.905" y1="1.27" x2="2.54" y2="0.635" width="0.1" layer="51"/>
<wire x1="2.54" y1="0.635" x2="2.54" y2="-0.635" width="0.1" layer="51"/>
<wire x1="2.54" y1="-0.635" x2="1.905" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-2.54" y1="0.635" x2="-1.905" y2="1.27" width="0.1" layer="51"/>
<wire x1="-1.905" y1="1.27" x2="-0.635" y2="1.27" width="0.1" layer="51"/>
<wire x1="-0.635" y1="1.27" x2="0" y2="0.635" width="0.1" layer="51"/>
<wire x1="0" y1="0.635" x2="0" y2="-0.635" width="0.1" layer="51"/>
<wire x1="0" y1="-0.635" x2="-0.635" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-0.635" y1="-1.27" x2="-1.905" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-1.905" y1="-1.27" x2="-2.54" y2="-0.635" width="0.1" layer="51"/>
<wire x1="0.635" y1="1.27" x2="0" y2="0.635" width="0.1" layer="51"/>
<wire x1="0" y1="-0.635" x2="0.635" y2="-1.27" width="0.1" layer="51"/>
<wire x1="1.905" y1="-1.27" x2="0.635" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-5.08" y1="0.635" x2="-5.08" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-5.08" y1="0.635" x2="-4.445" y2="1.27" width="0.1" layer="51"/>
<wire x1="-4.445" y1="1.27" x2="-3.175" y2="1.27" width="0.1" layer="51"/>
<wire x1="-3.175" y1="1.27" x2="-2.54" y2="0.635" width="0.1" layer="51"/>
<wire x1="-2.54" y1="0.635" x2="-2.54" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-2.54" y1="-0.635" x2="-3.175" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-3.175" y1="-1.27" x2="-4.445" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-4.445" y1="-1.27" x2="-5.08" y2="-0.635" width="0.1" layer="51"/>
<wire x1="2.54" y1="0.635" x2="3.175" y2="1.27" width="0.1" layer="51"/>
<wire x1="3.175" y1="1.27" x2="4.445" y2="1.27" width="0.1" layer="51"/>
<wire x1="4.445" y1="1.27" x2="5.08" y2="0.635" width="0.1" layer="51"/>
<wire x1="5.08" y1="0.635" x2="5.08" y2="-0.635" width="0.1" layer="51"/>
<wire x1="5.08" y1="-0.635" x2="4.445" y2="-1.27" width="0.1" layer="51"/>
<wire x1="4.445" y1="-1.27" x2="3.175" y2="-1.27" width="0.1" layer="51"/>
<wire x1="3.175" y1="-1.27" x2="2.54" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-5.18" y1="1.37" x2="5.18" y2="1.37" width="0.2" layer="21"/>
<wire x1="5.18" y1="1.37" x2="5.18" y2="-1.37" width="0.2" layer="21"/>
<wire x1="5.18" y1="-1.37" x2="-5.18" y2="-1.37" width="0.2" layer="21"/>
<wire x1="-5.18" y1="-1.37" x2="-5.18" y2="1.37" width="0.2" layer="21"/>
<rectangle x1="1.016" y1="-0.254" x2="1.524" y2="0.254" layer="51"/>
<rectangle x1="-1.524" y1="-0.254" x2="-1.016" y2="0.254" layer="51"/>
<rectangle x1="-4.064" y1="-0.254" x2="-3.556" y2="0.254" layer="51"/>
<rectangle x1="3.556" y1="-0.254" x2="4.064" y2="0.254" layer="51"/>
<text x="0" y="2.54" size="1.27" layer="25" align="center">&gt;NAME</text>
<text x="0" y="-2.54" size="1.27" layer="27" align="center">&gt;VALUE</text>
<polygon width="0.1524" layer="39" pour="solid">
<vertex x="-5.3038" y="-1.4938"/>
<vertex x="5.3038" y="-1.4938"/>
<vertex x="5.3038" y="1.4938"/>
<vertex x="-5.3038" y="1.4938"/>
</polygon>
</package>
<package name="1X04_90" urn="urn:adsk.eagle:footprint:47493542/14" library_version="65">
<description>Pin Header</description>
<pad name="1" x="-3.81" y="-2.77" drill="1.016" shape="octagon" first="yes"/>
<pad name="2" x="-1.27" y="-2.77" drill="1.016" shape="octagon"/>
<pad name="3" x="1.27" y="-2.77" drill="1.016" shape="octagon"/>
<pad name="4" x="3.81" y="-2.77" drill="1.016" shape="octagon"/>
<text x="0" y="8.89" size="1.27" layer="25" align="center">&gt;NAME</text>
<text x="0" y="-5.08" size="1.27" layer="27" align="center">&gt;VALUE</text>
<wire x1="-5.08" y1="-1.27" x2="-5.08" y2="1.27" width="0.1" layer="51"/>
<wire x1="-5.08" y1="-1.27" x2="-2.54" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-2.54" y1="-1.27" x2="-2.54" y2="1.27" width="0.1" layer="51"/>
<wire x1="-2.54" y1="1.27" x2="-5.08" y2="1.27" width="0.1" layer="51"/>
<wire x1="-2.54" y1="-1.27" x2="0" y2="-1.27" width="0.1" layer="51"/>
<wire x1="0" y1="-1.27" x2="0" y2="1.27" width="0.1" layer="51"/>
<wire x1="0" y1="1.27" x2="-2.54" y2="1.27" width="0.1" layer="51"/>
<wire x1="0" y1="-1.27" x2="2.54" y2="-1.27" width="0.1" layer="51"/>
<wire x1="2.54" y1="-1.27" x2="2.54" y2="1.27" width="0.1" layer="51"/>
<wire x1="2.54" y1="1.27" x2="0" y2="1.27" width="0.1" layer="51"/>
<wire x1="2.54" y1="-1.27" x2="5.08" y2="-1.27" width="0.1" layer="51"/>
<wire x1="5.08" y1="-1.27" x2="5.08" y2="1.27" width="0.1" layer="51"/>
<wire x1="5.08" y1="1.27" x2="2.54" y2="1.27" width="0.1" layer="51"/>
<wire x1="-5.18" y1="1.37" x2="5.18" y2="1.37" width="0.2" layer="21"/>
<wire x1="5.18" y1="1.37" x2="5.18" y2="-1.37" width="0.2" layer="21"/>
<wire x1="5.18" y1="-1.37" x2="-5.18" y2="-1.37" width="0.2" layer="21"/>
<wire x1="-5.18" y1="-1.37" x2="-5.18" y2="1.37" width="0.2" layer="21"/>
<wire x1="-4.13" y1="7.27" x2="-3.49" y2="7.27" width="0.127" layer="51"/>
<wire x1="-3.49" y1="7.27" x2="-3.49" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-3.49" y1="-3.09" x2="-4.13" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-4.13" y1="-3.09" x2="-4.13" y2="7.27" width="0.127" layer="51"/>
<wire x1="-1.59" y1="7.27" x2="-0.95" y2="7.27" width="0.127" layer="51"/>
<wire x1="-0.95" y1="7.27" x2="-0.95" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-0.95" y1="-3.09" x2="-1.59" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-1.59" y1="-3.09" x2="-1.59" y2="7.27" width="0.127" layer="51"/>
<wire x1="0.95" y1="7.27" x2="1.59" y2="7.27" width="0.127" layer="51"/>
<wire x1="1.59" y1="7.27" x2="1.59" y2="-3.09" width="0.127" layer="51"/>
<wire x1="1.59" y1="-3.09" x2="0.95" y2="-3.09" width="0.127" layer="51"/>
<wire x1="0.95" y1="-3.09" x2="0.95" y2="7.27" width="0.127" layer="51"/>
<wire x1="3.49" y1="7.27" x2="4.13" y2="7.27" width="0.127" layer="51"/>
<wire x1="4.13" y1="7.27" x2="4.13" y2="-3.09" width="0.127" layer="51"/>
<wire x1="4.13" y1="-3.09" x2="3.49" y2="-3.09" width="0.127" layer="51"/>
<wire x1="3.49" y1="-3.09" x2="3.49" y2="7.27" width="0.127" layer="51"/>
<rectangle x1="-4.13" y1="-3.09" x2="-3.49" y2="7.27" layer="51"/>
<rectangle x1="-1.59" y1="-3.09" x2="-0.95" y2="7.27" layer="51"/>
<rectangle x1="0.95" y1="-3.09" x2="1.59" y2="7.27" layer="51"/>
<rectangle x1="3.49" y1="-3.09" x2="4.13" y2="7.27" layer="51"/>
<polygon width="0.1524" layer="39" pour="solid">
<vertex x="-5.3038" y="-3.8238"/>
<vertex x="5.3038" y="-3.8238"/>
<vertex x="5.3038" y="7.5238"/>
<vertex x="-5.3038" y="7.5238"/>
</polygon>
</package>
<package name="1X02" urn="urn:adsk.eagle:footprint:47493538/12" library_version="65">
<description>Pin Header</description>
<pad name="1" x="-1.27" y="0" drill="1.016" shape="octagon" first="yes"/>
<pad name="2" x="1.27" y="0" drill="1.016" shape="octagon"/>
<wire x1="-1.905" y1="1.27" x2="-0.635" y2="1.27" width="0.1" layer="51"/>
<wire x1="-0.635" y1="1.27" x2="0" y2="0.635" width="0.1" layer="51"/>
<wire x1="0" y1="0.635" x2="0" y2="-0.635" width="0.1" layer="51"/>
<wire x1="0" y1="-0.635" x2="-0.635" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-2.54" y1="0.635" x2="-2.54" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-1.905" y1="1.27" x2="-2.54" y2="0.635" width="0.1" layer="51"/>
<wire x1="-2.54" y1="-0.635" x2="-1.905" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-0.635" y1="-1.27" x2="-1.905" y2="-1.27" width="0.1" layer="51"/>
<wire x1="0" y1="0.635" x2="0.635" y2="1.27" width="0.1" layer="51"/>
<wire x1="0.635" y1="1.27" x2="1.905" y2="1.27" width="0.1" layer="51"/>
<wire x1="1.905" y1="1.27" x2="2.54" y2="0.635" width="0.1" layer="51"/>
<wire x1="2.54" y1="0.635" x2="2.54" y2="-0.635" width="0.1" layer="51"/>
<wire x1="2.54" y1="-0.635" x2="1.905" y2="-1.27" width="0.1" layer="51"/>
<wire x1="1.905" y1="-1.27" x2="0.635" y2="-1.27" width="0.1" layer="51"/>
<wire x1="0.635" y1="-1.27" x2="0" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-2.64" y1="1.37" x2="2.64" y2="1.37" width="0.2" layer="21"/>
<wire x1="2.64" y1="1.37" x2="2.64" y2="-1.37" width="0.2" layer="21"/>
<wire x1="2.64" y1="-1.37" x2="-2.64" y2="-1.37" width="0.2" layer="21"/>
<wire x1="-2.64" y1="-1.37" x2="-2.64" y2="1.37" width="0.2" layer="21"/>
<rectangle x1="-1.524" y1="-0.254" x2="-1.016" y2="0.254" layer="51"/>
<rectangle x1="1.016" y1="-0.254" x2="1.524" y2="0.254" layer="51"/>
<text x="0" y="2.54" size="1.27" layer="25" align="center">&gt;NAME</text>
<text x="0" y="-2.54" size="1.27" layer="27" align="center">&gt;VALUE</text>
<polygon width="0.1524" layer="39" pour="solid">
<vertex x="-2.7638" y="-1.4938"/>
<vertex x="2.7638" y="-1.4938"/>
<vertex x="2.7638" y="1.4938"/>
<vertex x="-2.7638" y="1.4938"/>
</polygon>
</package>
<package name="1X02_90" urn="urn:adsk.eagle:footprint:47493536/12" library_version="65">
<description>Pin Header</description>
<pad name="1" x="-1.27" y="-2.77" drill="1.016" shape="octagon" first="yes"/>
<pad name="2" x="1.27" y="-2.77" drill="1.016" shape="octagon"/>
<text x="0" y="8.89" size="1.27" layer="25" align="center">&gt;NAME</text>
<text x="0" y="-5.08" size="1.27" layer="27" align="center">&gt;VALUE</text>
<wire x1="-2.54" y1="-1.27" x2="-2.54" y2="1.27" width="0.1" layer="51"/>
<wire x1="-2.54" y1="-1.27" x2="0" y2="-1.27" width="0.1" layer="51"/>
<wire x1="0" y1="-1.27" x2="0" y2="1.27" width="0.1" layer="51"/>
<wire x1="0" y1="1.27" x2="-2.54" y2="1.27" width="0.1" layer="51"/>
<wire x1="0" y1="-1.27" x2="2.54" y2="-1.27" width="0.1" layer="51"/>
<wire x1="2.54" y1="-1.27" x2="2.54" y2="1.27" width="0.1" layer="51"/>
<wire x1="2.54" y1="1.27" x2="0" y2="1.27" width="0.1" layer="51"/>
<wire x1="-2.64" y1="1.37" x2="2.64" y2="1.37" width="0.2" layer="21"/>
<wire x1="2.64" y1="1.37" x2="2.64" y2="-1.37" width="0.2" layer="21"/>
<wire x1="2.64" y1="-1.37" x2="-2.64" y2="-1.37" width="0.2" layer="21"/>
<wire x1="-2.64" y1="-1.37" x2="-2.64" y2="1.37" width="0.2" layer="21"/>
<wire x1="-1.59" y1="7.27" x2="-0.95" y2="7.27" width="0.127" layer="51"/>
<wire x1="-0.95" y1="7.27" x2="-0.95" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-0.95" y1="-3.09" x2="-1.59" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-1.59" y1="-3.09" x2="-1.59" y2="7.27" width="0.127" layer="51"/>
<wire x1="0.95" y1="7.27" x2="1.59" y2="7.27" width="0.127" layer="51"/>
<wire x1="1.59" y1="7.27" x2="1.59" y2="-3.09" width="0.127" layer="51"/>
<wire x1="1.59" y1="-3.09" x2="0.95" y2="-3.09" width="0.127" layer="51"/>
<wire x1="0.95" y1="-3.09" x2="0.95" y2="7.27" width="0.127" layer="51"/>
<rectangle x1="-1.59" y1="-3.09" x2="-0.95" y2="7.27" layer="51"/>
<rectangle x1="0.95" y1="-3.09" x2="1.59" y2="7.27" layer="51"/>
<polygon width="0.1524" layer="39" pour="solid">
<vertex x="-2.7638" y="-3.8238"/>
<vertex x="2.7638" y="-3.8238"/>
<vertex x="2.7638" y="7.5238"/>
<vertex x="-2.7638" y="7.5238"/>
</polygon>
</package>
</packages>
<packages3d>
<package3d name="1X07" urn="urn:adsk.eagle:package:51802604/2" type="model">
<description>Pin Header</description>
<packageinstances>
<packageinstance name="1X07"/>
</packageinstances>
</package3d>
<package3d name="1X07_90" urn="urn:adsk.eagle:package:51802607/2" type="model">
<description>Pin Header</description>
<packageinstances>
<packageinstance name="1X07_90"/>
</packageinstances>
</package3d>
<package3d name="1X04" urn="urn:adsk.eagle:package:51802636/2" type="model">
<description>Pin Header</description>
<packageinstances>
<packageinstance name="1X04"/>
</packageinstances>
</package3d>
<package3d name="1X04_90" urn="urn:adsk.eagle:package:51802638/2" type="model">
<description>Pin Header</description>
<packageinstances>
<packageinstance name="1X04_90"/>
</packageinstances>
</package3d>
<package3d name="1X02" urn="urn:adsk.eagle:package:51802571/2" type="model">
<description>Pin Header</description>
<packageinstances>
<packageinstance name="1X02"/>
</packageinstances>
</package3d>
<package3d name="1X02_90" urn="urn:adsk.eagle:package:51802565/2" type="model">
<description>Pin Header</description>
<packageinstances>
<packageinstance name="1X02_90"/>
</packageinstances>
</package3d>
</packages3d>
<symbols>
<symbol name="PINHD7" urn="urn:adsk.eagle:symbol:47493480/1" library_version="65">
<pin name="1" x="-5.08" y="7.62" visible="pad" length="middle" direction="pas"/>
<pin name="2" x="-5.08" y="5.08" visible="pad" length="middle" direction="pas"/>
<pin name="3" x="-5.08" y="2.54" visible="pad" length="middle" direction="pas"/>
<pin name="4" x="-5.08" y="0" visible="pad" length="middle" direction="pas"/>
<pin name="5" x="-5.08" y="-2.54" visible="pad" length="middle" direction="pas"/>
<pin name="6" x="-5.08" y="-5.08" visible="pad" length="middle" direction="pas"/>
<pin name="7" x="-5.08" y="-7.62" visible="pad" length="middle" direction="pas"/>
<wire x1="-1.27" y1="-10.16" x2="2.54" y2="-10.16" width="0.1524" layer="94"/>
<wire x1="2.54" y1="-10.16" x2="2.54" y2="10.16" width="0.1524" layer="94"/>
<wire x1="2.54" y1="10.16" x2="-1.27" y2="10.16" width="0.1524" layer="94"/>
<wire x1="-1.27" y1="10.16" x2="-1.27" y2="-10.16" width="0.1524" layer="94"/>
<wire x1="0" y1="7.62" x2="1.27" y2="7.62" width="0.6096" layer="94"/>
<wire x1="0" y1="5.08" x2="1.27" y2="5.08" width="0.6096" layer="94"/>
<wire x1="0" y1="2.54" x2="1.27" y2="2.54" width="0.6096" layer="94"/>
<wire x1="0" y1="0" x2="1.27" y2="0" width="0.6096" layer="94"/>
<wire x1="0" y1="-2.54" x2="1.27" y2="-2.54" width="0.6096" layer="94"/>
<wire x1="0" y1="-5.08" x2="1.27" y2="-5.08" width="0.6096" layer="94"/>
<wire x1="0" y1="-7.62" x2="1.27" y2="-7.62" width="0.6096" layer="94"/>
<text x="0" y="12.7" size="1.778" layer="95" align="top-center">&gt;NAME</text>
<text x="0" y="-12.7" size="1.778" layer="96" align="bottom-center">&gt;VALUE</text>
</symbol>
<symbol name="PINHD4" urn="urn:adsk.eagle:symbol:47493493/1" library_version="65">
<pin name="1" x="-5.08" y="5.08" visible="pad" length="middle" direction="pas"/>
<pin name="2" x="-5.08" y="2.54" visible="pad" length="middle" direction="pas"/>
<pin name="3" x="-5.08" y="0" visible="pad" length="middle" direction="pas"/>
<pin name="4" x="-5.08" y="-2.54" visible="pad" length="middle" direction="pas"/>
<wire x1="-1.27" y1="-5.08" x2="2.54" y2="-5.08" width="0.1524" layer="94"/>
<wire x1="2.54" y1="-5.08" x2="2.54" y2="7.62" width="0.1524" layer="94"/>
<wire x1="2.54" y1="7.62" x2="-1.27" y2="7.62" width="0.1524" layer="94"/>
<wire x1="-1.27" y1="7.62" x2="-1.27" y2="-5.08" width="0.1524" layer="94"/>
<wire x1="0" y1="5.08" x2="1.27" y2="5.08" width="0.6096" layer="94"/>
<wire x1="0" y1="2.54" x2="1.27" y2="2.54" width="0.6096" layer="94"/>
<wire x1="0" y1="0" x2="1.27" y2="0" width="0.6096" layer="94"/>
<wire x1="0" y1="-2.54" x2="1.27" y2="-2.54" width="0.6096" layer="94"/>
<text x="0" y="10.16" size="1.778" layer="95" align="top-center">&gt;NAME</text>
<text x="0" y="-7.62" size="1.778" layer="96" align="bottom-center">&gt;VALUE</text>
</symbol>
<symbol name="PINHD2" urn="urn:adsk.eagle:symbol:47493476/1" library_version="65">
<pin name="1" x="-5.08" y="2.54" visible="pad" length="middle" direction="pas"/>
<pin name="2" x="-5.08" y="0" visible="pad" length="middle" direction="pas"/>
<wire x1="-1.27" y1="-2.54" x2="2.54" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="2.54" y1="-2.54" x2="2.54" y2="5.08" width="0.1524" layer="94"/>
<wire x1="2.54" y1="5.08" x2="-1.27" y2="5.08" width="0.1524" layer="94"/>
<wire x1="-1.27" y1="5.08" x2="-1.27" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="0" y1="2.54" x2="1.27" y2="2.54" width="0.6096" layer="94"/>
<wire x1="0" y1="0" x2="1.27" y2="0" width="0.6096" layer="94"/>
<text x="0" y="7.62" size="1.778" layer="95" align="top-center">&gt;NAME</text>
<text x="0" y="-5.08" size="1.778" layer="96" align="bottom-center">&gt;VALUE</text>
</symbol>
</symbols>
<devicesets>
<deviceset name="PINHD-1X7" urn="urn:adsk.eagle:component:16494883/14" prefix="JP" library_version="65">
<description>Pin Header</description>
<gates>
<gate name="A" symbol="PINHD7" x="0" y="0"/>
</gates>
<devices>
<device name="" package="1X07">
<connects>
<connect gate="A" pin="1" pad="1"/>
<connect gate="A" pin="2" pad="2"/>
<connect gate="A" pin="3" pad="3"/>
<connect gate="A" pin="4" pad="4"/>
<connect gate="A" pin="5" pad="5"/>
<connect gate="A" pin="6" pad="6"/>
<connect gate="A" pin="7" pad="7"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:51802604/2"/>
</package3dinstances>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="Connectors" constant="no"/>
<attribute name="CATEGORY_L3" value="Male Pins" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="Headers" constant="no"/>
<attribute name="DESCRIPTION" value="Header-Straight-7 Position" constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="" constant="no"/>
<attribute name="PACKAGE_SIZE" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="PITCH" value="0.100&quot; (2.54mm)" constant="no"/>
<attribute name="ROHS" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="PACKAGE" value="Through Hole" constant="no"/>
</technology>
</technologies>
</device>
<device name="/90" package="1X07_90">
<connects>
<connect gate="A" pin="1" pad="1"/>
<connect gate="A" pin="2" pad="2"/>
<connect gate="A" pin="3" pad="3"/>
<connect gate="A" pin="4" pad="4"/>
<connect gate="A" pin="5" pad="5"/>
<connect gate="A" pin="6" pad="6"/>
<connect gate="A" pin="7" pad="7"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:51802607/2"/>
</package3dinstances>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="Connectors" constant="no"/>
<attribute name="CATEGORY_L3" value="Male Pins" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="Headers" constant="no"/>
<attribute name="DESCRIPTION" value="Header-Right Angle-7 Position" constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="" constant="no"/>
<attribute name="PACKAGE_SIZE" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="PITCH" value="0.100&quot; (2.54mm)" constant="no"/>
<attribute name="ROHS" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="PACKAGE" value="Through Hole" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="PINHD-1X4" urn="urn:adsk.eagle:component:16494870/14" prefix="JP" library_version="65">
<description>Pin Header</description>
<gates>
<gate name="A" symbol="PINHD4" x="0" y="0"/>
</gates>
<devices>
<device name="" package="1X04">
<connects>
<connect gate="A" pin="1" pad="1"/>
<connect gate="A" pin="2" pad="2"/>
<connect gate="A" pin="3" pad="3"/>
<connect gate="A" pin="4" pad="4"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:51802636/2"/>
</package3dinstances>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="Connectors" constant="no"/>
<attribute name="CATEGORY_L3" value="Male Pins" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="Headers" constant="no"/>
<attribute name="DESCRIPTION" value="Header-Straight-4 Position" constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="" constant="no"/>
<attribute name="PACKAGE_SIZE" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="PITCH" value="0.100&quot; (2.54mm)" constant="no"/>
<attribute name="ROHS" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="PACKAGE" value="Through Hole" constant="no"/>
</technology>
</technologies>
</device>
<device name="/90" package="1X04_90">
<connects>
<connect gate="A" pin="1" pad="1"/>
<connect gate="A" pin="2" pad="2"/>
<connect gate="A" pin="3" pad="3"/>
<connect gate="A" pin="4" pad="4"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:51802638/2"/>
</package3dinstances>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="Connectors" constant="no"/>
<attribute name="CATEGORY_L3" value="Male Pins" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="Headers" constant="no"/>
<attribute name="DESCRIPTION" value="Header-Right Angle-4 Position" constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="" constant="no"/>
<attribute name="PACKAGE_SIZE" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="PITCH" value="0.100&quot; (2.54mm)" constant="no"/>
<attribute name="ROHS" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="PACKAGE" value="Through Hole" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="PINHD-1X2" urn="urn:adsk.eagle:component:16494866/14" prefix="JP" library_version="65">
<description>Pin Header</description>
<gates>
<gate name="G$1" symbol="PINHD2" x="0" y="0"/>
</gates>
<devices>
<device name="" package="1X02">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:51802571/2"/>
</package3dinstances>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="Connectors" constant="no"/>
<attribute name="CATEGORY_L3" value="Male Pins" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="Headers" constant="no"/>
<attribute name="DESCRIPTION" value="Header-Straight-2 Position" constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="" constant="no"/>
<attribute name="PACKAGE_SIZE" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="PITCH" value="0.100&quot; (2.54mm)" constant="no"/>
<attribute name="ROHS" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="PACKAGE" value="Through Hole" constant="no"/>
</technology>
</technologies>
</device>
<device name="/90" package="1X02_90">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:51802565/2"/>
</package3dinstances>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="Connectors" constant="no"/>
<attribute name="CATEGORY_L3" value="Male Pins" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="Headers" constant="no"/>
<attribute name="DESCRIPTION" value="Header-Right Angle-2 Position" constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="" constant="no"/>
<attribute name="PACKAGE_SIZE" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="PITCH" value="0.100&quot; (2.54mm)" constant="no"/>
<attribute name="ROHS" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="PACKAGE" value="Through Hole" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
</libraries>
<attributes>
</attributes>
<variantdefs>
</variantdefs>
<classes>
<class number="0" name="default" width="0" drill="0">
</class>
</classes>
<parts>
<part name="J1" library="Connector" library_urn="urn:adsk.eagle:library:16378166" deviceset="PINHD-1X7" device="" package3d_urn="urn:adsk.eagle:package:51802604/2" value="XIAO D0-D6"/>
<part name="J2" library="Connector" library_urn="urn:adsk.eagle:library:16378166" deviceset="PINHD-1X7" device="" package3d_urn="urn:adsk.eagle:package:51802604/2" value="XIAO 5V-D7"/>
<part name="J3" library="Connector" library_urn="urn:adsk.eagle:library:16378166" deviceset="PINHD-1X4" device="" package3d_urn="urn:adsk.eagle:package:51802636/2" value="SENSOR"/>
<part name="J4" library="Connector" library_urn="urn:adsk.eagle:library:16378166" deviceset="PINHD-1X2" device="" package3d_urn="urn:adsk.eagle:package:51802571/2" value="PPK2"/>
<part name="JP1" library="Connector" library_urn="urn:adsk.eagle:library:16378166" deviceset="PINHD-1X2" device="" package3d_urn="urn:adsk.eagle:package:51802571/2" value="SENS JUMPER"/>
</parts>
<sheets>
<sheet>
<plain>
<text x="57.15" y="108.585" size="1.27" layer="97">D0</text>
<text x="57.15" y="106.045" size="1.27" layer="97">D1</text>
<text x="57.15" y="103.505" size="1.27" layer="97">D2</text>
<text x="57.15" y="100.965" size="1.27" layer="97">D3</text>
<text x="57.15" y="98.425" size="1.27" layer="97">D4 / SDA</text>
<text x="57.15" y="95.885" size="1.27" layer="97">D5 / SCL</text>
<text x="57.15" y="93.345" size="1.27" layer="97">D6</text>
<text x="133.35" y="108.585" size="1.27" layer="97">5V</text>
<text x="133.35" y="106.045" size="1.27" layer="97">GND</text>
<text x="133.35" y="103.505" size="1.27" layer="97">3V3</text>
<text x="133.35" y="100.965" size="1.27" layer="97">D10</text>
<text x="133.35" y="98.425" size="1.27" layer="97">D9</text>
<text x="133.35" y="95.885" size="1.27" layer="97">D8</text>
<text x="133.35" y="93.345" size="1.27" layer="97">D7</text>
<text x="57.15" y="42.545" size="1.27" layer="97">GND black</text>
<text x="57.15" y="40.005" size="1.27" layer="97">V+ red</text>
<text x="57.15" y="37.465" size="1.27" layer="97">SDA blue</text>
<text x="57.15" y="34.925" size="1.27" layer="97">SCL yellow</text>
<text x="133.35" y="40.005" size="1.27" layer="97">+ 3V3</text>
<text x="133.35" y="37.465" size="1.27" layer="97">- GND</text>
<text x="184.15" y="40.005" size="1.27" layer="97">3V3</text>
<text x="184.15" y="37.465" size="1.27" layer="97">3V3_SENS</text>
</plain>
<instances>
<instance part="J1" gate="A" x="50.8" y="101.6" smashed="yes">
<attribute name="NAME" x="50.8" y="114.3" size="1.778" layer="95" align="top-center"/>
<attribute name="VALUE" x="50.8" y="88.9" size="1.778" layer="96" align="bottom-center"/>
</instance>
<instance part="J2" gate="A" x="127" y="101.6" smashed="yes">
<attribute name="NAME" x="127" y="114.3" size="1.778" layer="95" align="top-center"/>
<attribute name="VALUE" x="127" y="88.9" size="1.778" layer="96" align="bottom-center"/>
</instance>
<instance part="J3" gate="A" x="50.8" y="38.1" smashed="yes">
<attribute name="NAME" x="50.8" y="48.26" size="1.778" layer="95" align="top-center"/>
<attribute name="VALUE" x="50.8" y="30.48" size="1.778" layer="96" align="bottom-center"/>
</instance>
<instance part="J4" gate="G$1" x="127" y="38.1" smashed="yes">
<attribute name="NAME" x="127" y="45.72" size="1.778" layer="95" align="top-center"/>
<attribute name="VALUE" x="127" y="33.02" size="1.778" layer="96" align="bottom-center"/>
</instance>
<instance part="JP1" gate="G$1" x="177.8" y="38.1" smashed="yes">
<attribute name="NAME" x="177.8" y="45.72" size="1.778" layer="95" align="top-center"/>
<attribute name="VALUE" x="177.8" y="33.02" size="1.778" layer="96" align="bottom-center"/>
</instance>
</instances>
<busses>
</busses>
<nets>
<net name="3V3" class="0">
<segment>
<pinref part="J2" gate="A" pin="3"/>
<wire x1="121.92" y1="104.14" x2="111.76" y2="104.14" width="0.1524" layer="91"/>
<label x="111.76" y="104.14" size="1.27" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="J4" gate="G$1" pin="1"/>
<wire x1="121.92" y1="40.64" x2="111.76" y2="40.64" width="0.1524" layer="91"/>
<label x="111.76" y="40.64" size="1.27" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="JP1" gate="G$1" pin="1"/>
<wire x1="172.72" y1="40.64" x2="162.56" y2="40.64" width="0.1524" layer="91"/>
<label x="162.56" y="40.64" size="1.27" layer="95" rot="R180"/>
</segment>
</net>
<net name="GND" class="0">
<segment>
<pinref part="J2" gate="A" pin="2"/>
<wire x1="121.92" y1="106.68" x2="111.76" y2="106.68" width="0.1524" layer="91"/>
<label x="111.76" y="106.68" size="1.27" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="J4" gate="G$1" pin="2"/>
<wire x1="121.92" y1="38.1" x2="111.76" y2="38.1" width="0.1524" layer="91"/>
<label x="111.76" y="38.1" size="1.27" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="J3" gate="A" pin="1"/>
<wire x1="45.72" y1="43.18" x2="35.56" y2="43.18" width="0.1524" layer="91"/>
<label x="35.56" y="43.18" size="1.27" layer="95" rot="R180"/>
</segment>
</net>
<net name="3V3_SENS" class="0">
<segment>
<pinref part="JP1" gate="G$1" pin="2"/>
<wire x1="172.72" y1="38.1" x2="162.56" y2="38.1" width="0.1524" layer="91"/>
<label x="162.56" y="38.1" size="1.27" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="J3" gate="A" pin="2"/>
<wire x1="45.72" y1="40.64" x2="35.56" y2="40.64" width="0.1524" layer="91"/>
<label x="35.56" y="40.64" size="1.27" layer="95" rot="R180"/>
</segment>
</net>
<net name="SDA" class="0">
<segment>
<pinref part="J1" gate="A" pin="5"/>
<wire x1="45.72" y1="99.06" x2="35.56" y2="99.06" width="0.1524" layer="91"/>
<label x="35.56" y="99.06" size="1.27" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="J3" gate="A" pin="3"/>
<wire x1="45.72" y1="38.1" x2="35.56" y2="38.1" width="0.1524" layer="91"/>
<label x="35.56" y="38.1" size="1.27" layer="95" rot="R180"/>
</segment>
</net>
<net name="SCL" class="0">
<segment>
<pinref part="J1" gate="A" pin="6"/>
<wire x1="45.72" y1="96.52" x2="35.56" y2="96.52" width="0.1524" layer="91"/>
<label x="35.56" y="96.52" size="1.27" layer="95" rot="R180"/>
</segment>
<segment>
<pinref part="J3" gate="A" pin="4"/>
<wire x1="45.72" y1="35.56" x2="35.56" y2="35.56" width="0.1524" layer="91"/>
<label x="35.56" y="35.56" size="1.27" layer="95" rot="R180"/>
</segment>
</net>
</nets>
</sheet>
</sheets>
</schematic>
</drawing>
<compatibility>
<note version="8.2" severity="warning">
Since Version 8.2, EAGLE supports online libraries. The ids
of those online libraries will not be understood (or retained)
with this version.
</note>
<note version="8.3" severity="warning">
Since Version 8.3, EAGLE supports URNs for individual library
assets (packages, symbols, and devices). The URNs of those assets
will not be understood (or retained) with this version.
</note>
<note version="8.3" severity="warning">
Since Version 8.3, EAGLE supports the association of 3D packages
with devices in libraries, schematics, and board files. Those 3D
packages will not be understood (or retained) with this version.
</note>
</compatibility>
</eagle>
