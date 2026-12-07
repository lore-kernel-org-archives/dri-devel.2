Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8932E606A68E
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=telenet.be header.i=@telenet.be header.a=rsa-sha256 header.s=r26 header.b=Ke3IZjoi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A7C910FC57;
	Tue,  8 Dec 2026 15:44:43 +0000 (UTC)
X-Greylist: delayed 301 seconds by postgrey-1.36 at gabe;
 Mon, 07 Dec 2026 21:10:29 UTC
Received: from andre.telenet-ops.be (andre.telenet-ops.be [195.130.132.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5DC3710F62F
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 21:10:29 +0000 (UTC)
Received: from smtpclient.apple ([94.224.4.152])
 by andre.telenet-ops.be with cmsmtp
 id dx5R2J00A3Gng6u01x5RTf; Mon, 07 Dec 2026 22:05:26 +0100
From: Jef ibens <jef.ibens@telenet.be>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.1\))
Subject: [RFC] drm/i915/display: Allow per-connector HDMI SPD source
 identification
Message-Id: <2A9BF0F2-7CC5-4BA1-98FD-646FABB9F814@telenet.be>
Date: Mon, 7 Dec 2026 22:05:15 +0100
Cc: rodrigo.vivi@intel.com, uma.shankar@intel.com,
 dri-devel@lists.freedesktop.org
To: intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
X-Mailer: Apple Mail (2.3864.700.51.1.1)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=telenet.be; s=r26;
 t=1796677526; bh=CjCgXGhK/cLw7lbZIHYbwjZjPzeOjwsvRni7UVZnSKY=;
 h=From:Content-Type:Content-Transfer-Encoding:Mime-Version:Subject:
 Message-Id:Date:Cc:To:From;
 b=Ke3IZjoiAY/NTeb1+cOPIFxdXFNGU0z/3gJ+Zqdh2xIGS1H6aQiEn9MQv/lGKciQq
 qbdjS0wV0EKfDRgNg6053edsJVrm6sy7YOnur+VyA4xscj4f8D4iME/JOhxFeqOSLN
 Xdceq3EG5Lr7DAAlIh9pz0eKR82yG2wfwsgOx20L8QCNno9LbJW2f+JXMrIxSoKxBm
 wiZtheeZPmGfjs5moFyAjBr4008pk+l1hxersowe4ZiN6oVO8qpYuo/xsnKwhWECcm
 U+orIAeJ33p+1Tas+xzSkPZjziriSgjBRn7DakV392RqotrFT9V3m5up3hOEmcJv0F
 98NPYS2kwT5YA==
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On an LG G4, the Source Device Information (SDI) byte in the HDMI Source
Product Description (SPD) InfoFrame affects which picture controls the
TV offers. Native Intel HDMI sets this byte to HDMI_SPD_SDI_PC in
intel_hdmi_compute_spd_infoframe(). A PC running a TV playback
application can consequently lose access to the TV's motion processing.

The source is an ASUS NUC 15 Pro NUC15CRKU5 with an Intel Core Ultra 5
225H processor and Intel Arc graphics (8086:7d51), connected directly
to HDMI1 on an LG OLED83G45LW (G4 series). The comparison used i915 on
Ubuntu 7.0.0-44-generic. The LG's own HDMI diagnostics showed:

                        Stock i915          One-line experiment
SPD Source Info        PC                  UNKNOWN
AVI Content Type       GRAPHICS            GRAPHICS
Automatic input label  PC                  HDMI1
TruMotion control      Unavailable         Available immediately

I have repeatedly observed that manually reclassifying the LG input
as a non-PC source works only until the next reboot. With the stock
Intel driver, every reboot of the ASUS NUC causes the LG to classify
HDMI1 as PC again. The picture-processing restrictions return,
including the loss of TruMotion.

The system is intended to operate as a dedicated, unattended photo
and video playback appliance, rather than as a conventional desktop
PC. Having to manually reclassify the HDMI input after every reboot
makes this configuration unnecessarily difficult to maintain.

With the experimental module, the TV offered TruMotion without manual
input reclassification. The source-side i915 InfoFrame dumps =
corroborated
the SPD and AVI fields. The only driver edit changed the SPD SDI byte
from PC (9) to UNKNOWN (0). The SPD vendor and product strings remained
"Intel" and "Integrated gfx".

The signed module ran with Secure Boot and integrity lockdown enabled.
Physical playback completed at 3840x2160 progressive at 50, 60000/1001
and 60 Hz. At each timing, i915 reported SPD UNKNOWN and AVI GRAPHICS,
KMS reported HLG/BT.2020, and the 48 kHz stereo HDMI PCM hardware
pointer advanced. After playback the PCM closed, DRM release completed
and the SDR idle console returned. The input label and TruMotion results
above were observed on the TV.

Would you accept an opt-in, per-connector choice of PC or UNKNOWN for
native HDMI outputs where the driver generates the SPD InfoFrame? PC
would remain the initial value and preserve the output seen by existing
userspace. The appliance could select UNKNOWN for its TV connector
without affecting another attached display.

The proposed setting would change only the SPD SDI byte. The existing
InfoFrame path would program the selected value when the connector
state changes and reprogram it when the connector is enabled again.
The vendor and product strings and the separate AVI content-type control
would keep their current semantics. Regression coverage should check
the default, opt-in and return to PC, independent connectors, and
reprogramming after disable/re-enable.

Ideally the selected SPD identification would take effect at the first
HDMI activation after boot. By the time the playback application starts,
the TV may already have classified the input as PC. Could a DRM
connector property be set early enough for the first driver-generated
SPD InfoFrame, including when the boot console enables the output?
Would an additional boot-time configuration mechanism be appropriate?
Which approach would maintainers prefer?

Thank you for considering this use case. I would be happy to provide
additional diagnostic information or test a proposed implementation
on this hardware.

Kind regards,

Jef ibens



Reproducer only, for discussion. This is the complete one-line code
change used for the physical comparison, shown against the Intel
drm-intel-next-2026-12-04 tag. It forces UNKNOWN on native HDMI.
The proposed upstream interface would retain PC by default.

diff --git a/drivers/gpu/drm/i915/display/intel_hdmi.c =
b/drivers/gpu/drm/i915/display/intel_hdmi.c
--- a/drivers/gpu/drm/i915/display/intel_hdmi.c
+++ b/drivers/gpu/drm/i915/display/intel_hdmi.c
@@ -813,7 +813,7 @@ intel_hdmi_compute_spd_infoframe(struct =
intel_encoder *encoder,
	if (drm_WARN_ON(encoder->base.dev, ret))
		return false;

-	frame->sdi =3D HDMI_SPD_SDI_PC;
+	frame->sdi =3D HDMI_SPD_SDI_UNKNOWN;

	ret =3D hdmi_spd_infoframe_check(frame);
	if (drm_WARN_ON(encoder->base.dev, ret))=
