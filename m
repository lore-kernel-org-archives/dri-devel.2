Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C0A606A680
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 00:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=telenet.be header.i=@telenet.be header.a=rsa-sha256 header.s=r26 header.b=Tqrtfdos
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 405AF10E4F2;
	Fri, 18 Dec 2026 00:05:56 +0000 (UTC)
Received: from andre.telenet-ops.be (andre.telenet-ops.be [195.130.132.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 927D010E4F2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 00:05:49 +0000 (UTC)
Received: from smtpclient.apple ([94.224.4.152])
 by andre.telenet-ops.be with cmsmtp
 id i05m2J0063Gng6u0105mW5; Fri, 18 Dec 2026 01:05:47 +0100
From: Jef ibens <jef.ibens@telenet.be>
Message-Id: <35505CA9-C6DB-4DD5-8385-F1996F6E5677@telenet.be>
Content-Type: multipart/alternative;
 boundary="Apple-Mail=_96790D39-7F75-4E50-9F8F-FE75824EE2B7"
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.1\))
Subject: Re: [RFC] drm/i915/display: Allow per-connector HDMI SPD source
 identification
Date: Fri, 18 Dec 2026 01:05:36 +0100
In-Reply-To: <2A9BF0F2-7CC5-4BA1-98FD-646FABB9F814@telenet.be>
Cc: rodrigo.vivi@intel.com, uma.shankar@intel.com,
 dri-devel@lists.freedesktop.org
To: intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
References: <2A9BF0F2-7CC5-4BA1-98FD-646FABB9F814@telenet.be>
X-Mailer: Apple Mail (2.3864.700.51.1.1)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=telenet.be; s=r26;
 t=1797552347; bh=RXLutQjSqlS8KAei1K79iIq2CKCzM00/eKPPjY1J8s8=;
 h=From:Message-Id:Content-Type:Mime-Version:Subject:Date:
 In-Reply-To:Cc:To:References:From;
 b=TqrtfdosnCzfEmnjfk24/+EddQON1b1YgwrybTasnW+/CyPh1P+BJPWVHE9c3Z1Mi
 kOr+5IZjrCCG/eXN5R1XkWZqb9LWIrg/rdK/QksjfV9QF0d88E/lHanMxQQDxJ2xxt
 glFtYD6b0ymSSJXJ3au5zE+X+Ym+r+pvha8b6Z6ADk4aYx2fwfYBWV5zh6HaBpsW5N
 u5dUseVHjQaB8uTJHcOvGXeXJx5aioqGb7OCyPpqq7xq9msyfGBeysHblhCQoeXj9l
 g7RsS1RJGUdwSsx4+ePVdsz5rlTgQBK4J3PP+XMU+5Zu/lCW+dN1ujk+yDDqFIrPCE
 uVRK/Nfn8q1bA==
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--Apple-Mail=_96790D39-7F75-4E50-9F8F-FE75824EE2B7
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=us-ascii

Hi all,

I would like to follow up on my RFC of December 7 regarding configurable =
HDMI SPD source identification.

Patchwork registered the proposal, but automatic CI was blocked because =
my email address is not on the allowlist. I understand this is a =
procedural restriction. If appropriate, could a project maintainer =
trigger the retest?

Since my original submission, an Ubuntu kernel update has provided =
further evidence of the practical maintenance problem.

The previously tested, signed i915 module with the single SPD =
modification was working on kernel 7.0.0-44. Following an update to =
7.0.0-48 and a subsequent reboot, the system reverted to the stock i915 =
driver as designed by our fallback mechanism.

The LG television's picture-processing restrictions returned. Manually =
changing the HDMI input classification to Blu-ray Player immediately =
restored access to TruMotion.

Maintaining a custom signed graphics driver across kernel updates, =
solely to change one HDMI identification byte, represents a considerable =
maintenance burden for an otherwise standard Linux-based media =
appliance.

I would particularly appreciate feedback on whether the maintainers =
would be open to an upstream solution that:

Preserves the existing PC identification by default.
Allows an explicit opt-in to UNKNOWN identification.
Supports configuration before the first HDMI activation at boot.
Leaves AVI content-type signalling and all other HDMI metadata =
unchanged.
The submitted one-line change is intended only as a reproducer. I am =
primarily seeking feedback on the preferred upstream approach before =
pursuing a complete implementation.

I remain available to perform hardware validation on the ASUS NUC and LG =
G4, including cold boots, multiple refresh rates and HDR playback.

Thank you for your time and consideration.

Kind regards,

Jef ibens




> On 7 Dec 2026, at 22:05, Jef ibens <jef.ibens@telenet.be> wrote:
>=20
> On an LG G4, the Source Device Information (SDI) byte in the HDMI =
Source
> Product Description (SPD) InfoFrame affects which picture controls the
> TV offers. Native Intel HDMI sets this byte to HDMI_SPD_SDI_PC in
> intel_hdmi_compute_spd_infoframe(). A PC running a TV playback
> application can consequently lose access to the TV's motion =
processing.
>=20
> The source is an ASUS NUC 15 Pro NUC15CRKU5 with an Intel Core Ultra 5
> 225H processor and Intel Arc graphics (8086:7d51), connected directly
> to HDMI1 on an LG OLED83G45LW (G4 series). The comparison used i915 on
> Ubuntu 7.0.0-44-generic. The LG's own HDMI diagnostics showed:
>=20
>                        Stock i915          One-line experiment
> SPD Source Info        PC                  UNKNOWN
> AVI Content Type       GRAPHICS            GRAPHICS
> Automatic input label  PC                  HDMI1
> TruMotion control      Unavailable         Available immediately
>=20
> I have repeatedly observed that manually reclassifying the LG input
> as a non-PC source works only until the next reboot. With the stock
> Intel driver, every reboot of the ASUS NUC causes the LG to classify
> HDMI1 as PC again. The picture-processing restrictions return,
> including the loss of TruMotion.
>=20
> The system is intended to operate as a dedicated, unattended photo
> and video playback appliance, rather than as a conventional desktop
> PC. Having to manually reclassify the HDMI input after every reboot
> makes this configuration unnecessarily difficult to maintain.
>=20
> With the experimental module, the TV offered TruMotion without manual
> input reclassification. The source-side i915 InfoFrame dumps =
corroborated
> the SPD and AVI fields. The only driver edit changed the SPD SDI byte
> from PC (9) to UNKNOWN (0). The SPD vendor and product strings =
remained
> "Intel" and "Integrated gfx".
>=20
> The signed module ran with Secure Boot and integrity lockdown enabled.
> Physical playback completed at 3840x2160 progressive at 50, 60000/1001
> and 60 Hz. At each timing, i915 reported SPD UNKNOWN and AVI GRAPHICS,
> KMS reported HLG/BT.2020, and the 48 kHz stereo HDMI PCM hardware
> pointer advanced. After playback the PCM closed, DRM release completed
> and the SDR idle console returned. The input label and TruMotion =
results
> above were observed on the TV.
>=20
> Would you accept an opt-in, per-connector choice of PC or UNKNOWN for
> native HDMI outputs where the driver generates the SPD InfoFrame? PC
> would remain the initial value and preserve the output seen by =
existing
> userspace. The appliance could select UNKNOWN for its TV connector
> without affecting another attached display.
>=20
> The proposed setting would change only the SPD SDI byte. The existing
> InfoFrame path would program the selected value when the connector
> state changes and reprogram it when the connector is enabled again.
> The vendor and product strings and the separate AVI content-type =
control
> would keep their current semantics. Regression coverage should check
> the default, opt-in and return to PC, independent connectors, and
> reprogramming after disable/re-enable.
>=20
> Ideally the selected SPD identification would take effect at the first
> HDMI activation after boot. By the time the playback application =
starts,
> the TV may already have classified the input as PC. Could a DRM
> connector property be set early enough for the first driver-generated
> SPD InfoFrame, including when the boot console enables the output?
> Would an additional boot-time configuration mechanism be appropriate?
> Which approach would maintainers prefer?
>=20
> Thank you for considering this use case. I would be happy to provide
> additional diagnostic information or test a proposed implementation
> on this hardware.
>=20
> Kind regards,
>=20
> Jef ibens
>=20
>=20
>=20
> Reproducer only, for discussion. This is the complete one-line code
> change used for the physical comparison, shown against the Intel
> drm-intel-next-2026-12-04 tag. It forces UNKNOWN on native HDMI.
> The proposed upstream interface would retain PC by default.
>=20
> diff --git a/drivers/gpu/drm/i915/display/intel_hdmi.c =
b/drivers/gpu/drm/i915/display/intel_hdmi.c
> --- a/drivers/gpu/drm/i915/display/intel_hdmi.c
> +++ b/drivers/gpu/drm/i915/display/intel_hdmi.c
> @@ -813,7 +813,7 @@ intel_hdmi_compute_spd_infoframe(struct =
intel_encoder *encoder,
> 	if (drm_WARN_ON(encoder->base.dev, ret))
> 		return false;
>=20
> -	frame->sdi =3D HDMI_SPD_SDI_PC;
> +	frame->sdi =3D HDMI_SPD_SDI_UNKNOWN;
>=20
> 	ret =3D hdmi_spd_infoframe_check(frame);
> 	if (drm_WARN_ON(encoder->base.dev, ret))


--Apple-Mail=_96790D39-7F75-4E50-9F8F-FE75824EE2B7
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=us-ascii

<html aria-label=3D"message body"><head><meta http-equiv=3D"content-type" =
content=3D"text/html; charset=3Dus-ascii"></head><body =
style=3D"overflow-wrap: break-word; -webkit-nbsp-mode: space; =
line-break: after-white-space;"><p>Hi all,</p><p>I would like to follow =
up on my RFC of December 7 regarding configurable HDMI SPD source =
identification.</p><p>Patchwork registered the proposal, but automatic =
CI was blocked because my email address is not on the allowlist. I =
understand this is a procedural restriction. If appropriate, could a =
project maintainer trigger the retest?</p><p>Since my original =
submission, an Ubuntu kernel update has provided further evidence of the =
practical maintenance problem.</p><p>The previously tested, signed i915 =
module with the single SPD modification was working on kernel 7.0.0-44. =
Following an update to 7.0.0-48 and a subsequent reboot, the system =
reverted to the stock i915 driver as designed by our fallback =
mechanism.</p><p>The LG television's picture-processing restrictions =
returned. Manually changing the HDMI input classification to Blu-ray =
Player immediately restored access to TruMotion.</p><p>Maintaining a =
custom signed graphics driver across kernel updates, solely to change =
one HDMI identification byte, represents a considerable maintenance =
burden for an otherwise standard Linux-based media appliance.</p><p>I =
would particularly appreciate feedback on whether the maintainers would =
be open to an upstream solution that:</p><ul><li>Preserves the existing =
PC identification by default.</li><li>Allows an explicit opt-in to =
UNKNOWN identification.</li><li>Supports configuration before the first =
HDMI activation at boot.</li><li>Leaves AVI content-type signalling and =
all other HDMI metadata unchanged.</li></ul><p>The submitted one-line =
change is intended only as a reproducer. I am primarily seeking feedback =
on the preferred upstream approach before pursuing a complete =
implementation.</p><p>I remain available to perform hardware validation =
on the ASUS NUC and LG G4, including cold boots, multiple refresh rates =
and HDR playback.</p><p>Thank you for your time and =
consideration.</p><p>Kind regards,</p><p>Jef =
ibens</p><p><br></p><div><br><blockquote type=3D"cite"><div>On 7 Dec =
2026, at 22:05, Jef ibens &lt;jef.ibens@telenet.be&gt; wrote:</div><br =
class=3D"Apple-interchange-newline"><div><div>On an LG G4, the Source =
Device Information (SDI) byte in the HDMI Source<br>Product Description =
(SPD) InfoFrame affects which picture controls the<br>TV offers. Native =
Intel HDMI sets this byte to HDMI_SPD_SDI_PC =
in<br>intel_hdmi_compute_spd_infoframe(). A PC running a TV =
playback<br>application can consequently lose access to the TV's motion =
processing.<br><br>The source is an ASUS NUC 15 Pro NUC15CRKU5 with an =
Intel Core Ultra 5<br>225H processor and Intel Arc graphics (8086:7d51), =
connected directly<br>to HDMI1 on an LG OLED83G45LW (G4 series). The =
comparison used i915 on<br>Ubuntu 7.0.0-44-generic. The LG's own HDMI =
diagnostics showed:<br><br> =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Stock =
i915 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;One-line =
experiment<br>SPD Source Info =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;PC =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;UNKNOWN<br>AVI Content Type =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;GRAPHICS =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;GRAPHICS=
<br>Automatic input label &nbsp;PC =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;HDMI1<br>TruMotion control =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Unavailable =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Available =
immediately<br><br>I have repeatedly observed that manually =
reclassifying the LG input<br>as a non-PC source works only until the =
next reboot. With the stock<br>Intel driver, every reboot of the ASUS =
NUC causes the LG to classify<br>HDMI1 as PC again. The =
picture-processing restrictions return,<br>including the loss of =
TruMotion.<br><br>The system is intended to operate as a dedicated, =
unattended photo<br>and video playback appliance, rather than as a =
conventional desktop<br>PC. Having to manually reclassify the HDMI input =
after every reboot<br>makes this configuration unnecessarily difficult =
to maintain.<br><br>With the experimental module, the TV offered =
TruMotion without manual<br>input reclassification. The source-side i915 =
InfoFrame dumps corroborated<br>the SPD and AVI fields. The only driver =
edit changed the SPD SDI byte<br>from PC (9) to UNKNOWN (0). The SPD =
vendor and product strings remained<br>"Intel" and "Integrated =
gfx".<br><br>The signed module ran with Secure Boot and integrity =
lockdown enabled.<br>Physical playback completed at 3840x2160 =
progressive at 50, 60000/1001<br>and 60 Hz. At each timing, i915 =
reported SPD UNKNOWN and AVI GRAPHICS,<br>KMS reported HLG/BT.2020, and =
the 48 kHz stereo HDMI PCM hardware<br>pointer advanced. After playback =
the PCM closed, DRM release completed<br>and the SDR idle console =
returned. The input label and TruMotion results<br>above were observed =
on the TV.<br><br>Would you accept an opt-in, per-connector choice of PC =
or UNKNOWN for<br>native HDMI outputs where the driver generates the SPD =
InfoFrame? PC<br>would remain the initial value and preserve the output =
seen by existing<br>userspace. The appliance could select UNKNOWN for =
its TV connector<br>without affecting another attached =
display.<br><br>The proposed setting would change only the SPD SDI byte. =
The existing<br>InfoFrame path would program the selected value when the =
connector<br>state changes and reprogram it when the connector is =
enabled again.<br>The vendor and product strings and the separate AVI =
content-type control<br>would keep their current semantics. Regression =
coverage should check<br>the default, opt-in and return to PC, =
independent connectors, and<br>reprogramming after =
disable/re-enable.<br><br>Ideally the selected SPD identification would =
take effect at the first<br>HDMI activation after boot. By the time the =
playback application starts,<br>the TV may already have classified the =
input as PC. Could a DRM<br>connector property be set early enough for =
the first driver-generated<br>SPD InfoFrame, including when the boot =
console enables the output?<br>Would an additional boot-time =
configuration mechanism be appropriate?<br>Which approach would =
maintainers prefer?<br><br>Thank you for considering this use case. I =
would be happy to provide<br>additional diagnostic information or test a =
proposed implementation<br>on this hardware.<br><br>Kind =
regards,<br><br>Jef ibens<br><br><br><br>Reproducer only, for =
discussion. This is the complete one-line code<br>change used for the =
physical comparison, shown against the =
Intel<br>drm-intel-next-2026-12-04 tag. It forces UNKNOWN on native =
HDMI.<br>The proposed upstream interface would retain PC by =
default.<br><br>diff --git a/drivers/gpu/drm/i915/display/intel_hdmi.c =
b/drivers/gpu/drm/i915/display/intel_hdmi.c<br>--- =
a/drivers/gpu/drm/i915/display/intel_hdmi.c<br>+++ =
b/drivers/gpu/drm/i915/display/intel_hdmi.c<br>@@ -813,7 +813,7 @@ =
intel_hdmi_compute_spd_infoframe(struct intel_encoder *encoder,<br><span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>if =
(drm_WARN_ON(encoder-&gt;base.dev, ret))<br><span class=3D"Apple-tab-span"=
 style=3D"white-space:pre">	</span><span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span>return false;<br><br>-<span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	=
</span>frame-&gt;sdi =3D HDMI_SPD_SDI_PC;<br>+<span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	=
</span>frame-&gt;sdi =3D HDMI_SPD_SDI_UNKNOWN;<br><br><span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>ret =3D =
hdmi_spd_infoframe_check(frame);<br><span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span>if =
(drm_WARN_ON(encoder-&gt;base.dev, =
ret))</div></div></blockquote></div><br></body></html>=

--Apple-Mail=_96790D39-7F75-4E50-9F8F-FE75824EE2B7--
