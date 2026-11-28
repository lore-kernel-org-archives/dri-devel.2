Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172C6606A33E
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:13:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=l32qUi5D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F07410E907;
	Mon, 30 Nov 2026 15:13:07 +0000 (UTC)
Received: from out162-62-57-137.mail.qq.com (out162-62-57-137.mail.qq.com
 [162.62.57.137])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 024F910E034
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 14:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1795877114; bh=bclc+UrCWkqE/Q6i9Fo0k4c7+1YBHLWtEqXI4UaXYkg=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=l32qUi5Dk+9ObcMjj/M7JCLb0CLeAHmBJ1jUxyyaXrnAx/x0oisxztNZ2FUQhzhhj
 YUXOAUfrycJCnRTdgWq0pFQqu36aytK+f+bT//GyMSxRQVeASS0PaL7XJ0/7jCsfvr
 6KvRJUg+4GjjQJ6Xq6N5n66Vv19HvgQa1GV2IkDw=
Received: from PhorusPC.localdomain ([112.43.30.154])
 by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
 id 971218A4; Sat, 28 Nov 2026 22:37:49 +0800
X-QQ-mid: xmsmtpt1795876669t02ax0wpo
Message-ID: <tencent_0D8198B109A402150BF10D834DC9F43E530A@qq.com>
X-QQ-XMAILINFO: NhUkPfKlCtQwkJCi+Lg/LDyB/T8w+uYckg5P70wZYbQ4u0hzMg29TY6ypgdGPo
 7ohV0yC8Eyz539sy9QPTM4PD+BdptKT6ArKuFyfThzbowSoiANpVvyMlJY1elW67RBwtKPcqS8NV
 3oAbLqqYGJNuaAKBiF1Piuq3J3j2cQ84LnBcaku4uvlXWwX4cmxxbOU0qZye8jZWr4N67KLrrnsJ
 Pwhr1gyvYXr5dElIZ/JibSpdcULp2HZrJXV7UeU8OrakSWNpdbYkJ1F7gDwGFIxgH2zZuZUMwqep
 6S31x2UmYsXC3tVPaXS54VLBdZLV6yPuFvE8CLFrcCNl3QkKzfMfmEU+12woWIk66OaXt+LgwIRI
 GCYK5+xgqXOQN1fmDydzpjuPZdXrYebeK8cUUvyw31WBsRhM60zvswEzFoWNymHa4z5sahbqXIfH
 oSy7XVMo5fa6quZqelWEnh5eAPh0egSXuspLcc+QWmw9xkKGVLGkh9xncGlst5fy/YF0tbOYuR6n
 wIrPHuEy9eGxDqOn/Gb7A9OZNXF0CqduvWx4bUDtKhEeyt0gQ87bIWKEpLmckMzWY6qcCcWAJuw2
 YlZOIp08DfZugPA7NXNCqHbP1fWOChY1VXQPBcL3h1JmlO0zBn7F4dNuVdTCwUwdex0lcdto2W13
 5xfI7r4BJ+5BM2BXly1pyvIL8xwuW/b9rTewyMnpOtlKOtmNjKj34GuVwZnwuZd73Cb3oDdHjDsd
 T1XQfXHADNkEb4a4arZPz8AgLz0P9tgsGfsG3Ei9Jre2/kE2Ci0DpFNKrJrOPq5TfvUQynA9w4tV
 PlScHgyy+x/iXsSKDa6dxckbU02j3+E1elDvP7LgpgW/VdTvbTtzPNpKhaouKslufAau9Yhcywe9
 aoV26zYLrzuFdaRV7AZconBKSsufkqtGgpSXTFlZk290eh5Xduj7pBa3lxFXHM/FliA+z/bBHl5d
 7akdBlt1qcFKjjvJk+aq6p6lcHVH3i2tBojY55gDYjGEVvH0+oixusYgneJ5p9cqmzuPjSDeCPuW
 U83fLjIWSYTllbSVnWZkZciLmZVhcpa/mx75oHyjWaxpAfrGjmhOpg1SaDW7creyfQC5uacdMUZz
 w5ULQeS9RC54Ns8yMiPneoH7JODVwUiBIKxvCv
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Zhixiang Yu <littleyuer666@qq.com>
To: Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] drm/msm/dsi: use the DSC 1.2 RC table for 1.2 panels
 (resend with the current maintainer addresses)
Date: Sat, 28 Nov 2026 22:37:34 +0800
X-OQ-MSGID: <179587665445.1408.12490717564230529329@qq.com>
In-Reply-To: <tencent_5ACF8B20776C5AA9A1C5D37C67600532AB08@qq.com>
References: <tencent_5ACF8B20776C5AA9A1C5D37C67600532AB08@qq.com>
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

Hi,

the original submission went to the lists but the CCs used the retired
quicinc.com address, and it bounced. The patch is in the archives here:

  https://lore.kernel.org/dri-devel/tencent_5ACF8B20776C5AA9A1C5D37C67600532A=
B08@qq.com/

Nothing else changed; the body below is the same patch. Sorry for the noise.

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

