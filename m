Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7930F606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=YrG4JlB3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 287E610F194;
	Mon, 30 Nov 2026 15:15:31 +0000 (UTC)
X-Greylist: delayed 438 seconds by postgrey-1.36 at gabe;
 Sat, 28 Nov 2026 14:42:56 UTC
Received: from out162-62-57-137.mail.qq.com (out162-62-57-137.mail.qq.com
 [162.62.57.137])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B47810E371
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 14:42:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1795876972; bh=/erwlKU4Qt5qlsYt+hD47EAu/kfrXvbGjQdsXs1DRRI=;
 h=From:To:Cc:Subject:Date;
 b=YrG4JlB35RRIdNhs5SIEEtQEVpSdwzIjikUVqv71FoZBbHtNRQ2+kBj07/7awiHCk
 6TlyLSTAJO4irpNGh97rPNe4KTfNSA2zNsiunoLIlZeD+dStVWt1Tp6mvUaUxl1vX9
 bsq26ufXTsv6tShOwcRMg5ePp1ZWHBR5XsVpw9R0=
Received: from PhorusPC.localdomain ([112.43.31.17])
 by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
 id 8DFB9E06; Sat, 28 Nov 2026 22:35:31 +0800
X-QQ-mid: xmsmtpt1795876531t9h3pnkbg
Message-ID: <tencent_5ACF8B20776C5AA9A1C5D37C67600532AB08@qq.com>
X-QQ-XMAILINFO: MBHEkxMsYPCYZ9dLnjPj1Rv6dND3vQgIg5c5uuKSR+38MBs1zEVodlsBCpS/Uh
 B4WLQAHZoDwdJDDDZ2eiJ+KD7UIqwF/fMrrtkSgH7kItfGC6o4mVZt7y5nJakywFaSZ7wn2he1Wv
 E53ONqh7OIZb25IXWzi0n+4nXCYIgHOVWyZRnXbsNJ6G7FpM78xdUwJT+bfdsmkNoPf1fSj8VBGu
 2P6SnncW8Rx3JA0UQMIbNOCb3b5ZbEnOUe+L3CZzKAuw4FP/ImRp5LADx1Dlb9mm+3hEsM3ojwm0
 2s5RoHDOLg36bnSe4WjbO4TtZx8M7nNvnv6ESa++ZkI0X9nFxuC9MFgWja0KNZ3IF33/lCf8wSVJ
 vWuKKbr4gSqlb52wmEYZVB1h8kVZYGQIF/3tfFbForUIeuxeh+SdLPH9Rq308kBcV5AaixjEqW/U
 eVRQUQxpFshjsdVKrfiysXPGp2BU+aJfBNOIDQFlCW49qfVVKaSyXI2/dnNo+tNc+NfVCYyShi4s
 uBfsE7i94WjNyyDdO6ke+ZAqgVdCNkbDJw1DAf4UbF+Zy6Or0pyDs/QzzI5nOR5ldXwyKFYCQiVZ
 5PIy6pI6kVom3HsUol+I/KI8lC/f/yJQ8krslMkS7A41FungnpwaTVy4OMpx2ywLlOYCzQOyS7sB
 3lCuh9cQqaup2qmteh4LqV/SkshnTJ+q74Uyp40SMHQRARNfin86Ly+lwn0lZi6eSnLNGzZkZlrU
 a1MR+Z030UdYxqSFsDq15XU7xs1ey/1Gwvn0aA8o3j0vc0rsX+bRMzwIz3vniESxclvCso0geUlZ
 6/tAWoNuQyh1AJQxmTCBXmKFsjp0La450MRnsgWpVIl54cOLHzcM2Iq8hn0TfdjTKIz1kn5QxmyC
 YRAdlbX6a5jdCMcDR2DnrHykJaHQ0TW47jJJYoKqSxpsZV8RTvBxC5oljA6X0DB71h8h1JFG8uc8
 dSTQ4kTAkl66+9GMYv2Nmc1rS0k9L/fMhfkIchqbSHemc3akRf5FAeYvWf564wwwOKksrJoSGCPl
 fhh3Rg8d/Okc5G+QCs2dhMXgaNeXxXFiWP/ss5iVyb0goe5SUpDqOJW+Rm6vUiU9PtiE/be1PwP/
 1SkaZNMxu/A9ogWE8=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Zhixiang Yu <littleyuer666@qq.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org,
 Dmitry Baryshkov <dmitry.baryshkov@linaro.org>,
 Abhinav Kumar <quic_abhinavk@quicinc.com>
Subject: [PATCH] drm/msm/dsi: use the DSC 1.2 RC table for 1.2 panels
Date: Sat, 28 Nov 2026 22:35:17 +0800
X-OQ-MSGID: <179587651736.1390.6674853883021858176@qq.com>
X-Mailer: smtp-send (script)
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dsi_populate_dsc_params() always programs the pre-SCR (DSC 1.1)
rate-control parameters.  A panel that advertises DSC 1.2 needs the
1.2 table: with the 1.1 values the decoder reconstructs the wrong
quantisation parameters, and the result is horizontal banding across
the whole picture.  Solid colours still look correct, which makes the
problem easy to miss and easy to blame on the panel or the PHY.

Pick the table from dsc_version_minor, as the DRM DSC helpers expect.
Panels that report 1.1 keep the pre-SCR table, so existing devices are
unaffected.

Tested on Xiaomi Redmi K80 Pro (SM8750, o11u panel: DSC 1.2,
1440x3200, slice 720x20, 10 bpc).  Before: every non-uniform image
shows horizontal stripes.  After: the panel renders correctly.

Signed-off-by: Zhixiang Yu <littleyuer666@qq.com>
---
 drivers/gpu/drm/msm/dsi/dsi_host.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/dsi_host.c b/drivers/gpu/drm/msm/dsi/dsi=
_host.c
--- a/drivers/gpu/drm/msm/dsi/dsi_host.c
+++ b/drivers/gpu/drm/msm/dsi/dsi_host.c
@@ -1910,8 +1910,12 @@ static int dsi_populate_dsc_params(struct msm_dsi_host=
 *msm_host, struct drm_dsc
 	drm_dsc_set_const_params(dsc);
 	drm_dsc_set_rc_buf_thresh(dsc);
=20
-	/* DPU supports only pre-SCR panels */
-	ret =3D drm_dsc_setup_rc_params(dsc, DRM_DSC_1_1_PRE_SCR);
+	/*
+	 * Match the rate-control table to the panel: a DSC 1.2 panel given the
+	 * pre-SCR (1.1) table decodes into horizontal bands.
+	 */
+	ret =3D drm_dsc_setup_rc_params(dsc, dsc->dsc_version_minor =3D=3D 2 ?
+				      DRM_DSC_1_2_444 : DRM_DSC_1_1_PRE_SCR);
 	if (ret) {
 		DRM_DEV_ERROR(&msm_host->pdev->dev, "could not find DSC RC parameters\n");
 		return ret;
--=20
2.43.0

