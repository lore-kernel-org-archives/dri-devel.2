Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 130FF606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 02:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o0dBjdYc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E28910E3EA;
	Mon, 14 Dec 2026 02:40:37 +0000 (UTC)
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com
 [209.85.216.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED6E910E3EA
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 02:40:30 +0000 (UTC)
Received: by mail-pj1-f49.google.com with SMTP id
 98e67ed59e1d1-3b5f0fe6f68so402393a91.2
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 18:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797216030; x=1797820830; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=3aeZU5V/XO73XwvJDvn1mRasbwOedCbg0FCYumXjLKA=;
 b=o0dBjdYcOe0GQY9KK/SdUoDG+oB51pNZ08PoVqNonhsBxIrGxa+0zUYyxIg/CTPWqn
 o2qzNCdHY3dn0ElJzhikz7t1Z2U9l6Sy2WDckFxgNplBdD1DytPm0cehFlJ818iWvrmB
 70bpiv91BrfRX4dnr/ZpDbBAPTT4AF2TscshyeHe/MdrvkX2YLv9lqH7oJT70pbaFkng
 ywSDK+BSuf7EQBccGP1XPhi/1FC45p8i1qs9UdNvAYX6F3Hb4vLFYHkzUm0WIx6sr/nd
 0xDWKzFo07tZ4sMvFnY37DNR1/Et8ZDROFzm0MwnolHl0c+yPwe7ozRPMW4RonRqfZuX
 FLlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797216030; x=1797820830;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3aeZU5V/XO73XwvJDvn1mRasbwOedCbg0FCYumXjLKA=;
 b=dJrHKIXbxH4DeYARJw5+aDWcdCARdhLr8nt5FVtzFhMUgWMaPwtEGe1mQn9eRDFEDM
 8Ce66SkLyyzfHeXelBEkyxk8l0oi2vpVWzPrtzD4Infrm1yWMCz9wDerLOeeKHaM7j8A
 pEf+FVl2xivlNXZM5q6lS/i2BG5PGkjh7sV+UORINZ3RgI3njOWGgGXJPIVsQp8Nkg/Q
 6l6O2t88+I5BNykvZZ8Iqo+PDJUv9YKZPft1auE0CJQOnquwyoli/i8TDY10xBecb9eS
 JXq8pmA4rWBkWrsrYfP99YPy+284NBIIMRrx8iD8+bn0eIZNgOeCF3nj96kByKGPgjgC
 jw6A==
X-Forwarded-Encrypted: i=1;
 AL+hErF1hE4LjPL830b14W1LJRvSEvredgt4zVQIKC1PW+vyTS+GKwKZsmZQvM6OZDo2lLWb7cijRsH4TkU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFyKFY3BMRCKh9NQgf8JcTZ7IPjWK0LHK8Lwbd523F/b7At2qCt
 RbtM6qC9QQS/v3MtUUOGj0X2edp//1Osm/BV/18DzqCQSqbz0ZBW673E
X-Gm-Gg: AZFdTZfkfv57O12EN5gy81znfAsY1NdDLmhUG89h/Tfs+IHGhb3R3NaGFQcKSGsQa/C
 7oD7UprG0N5C5td4cA9vm7mh2szlWWNS1rqXlQH/wEg+i1lWkYbWX//xL9SxsKpgV6wiR9h6sNY
 Ad4CMd/s2tDVlF2JKzRmGTFfffSczuoHk430du1l3i/c2QpRlxdP66JRXat+5F7BuFawqkxEPZW
 xF9HdXkV6pjF7j9z7oiPa9bJyWvyxuc2qjslkGiFDHJzKon4JY23TmArtsNMKIQJcUlK3ZMtsuw
 qCuGbToue9L6YJE8E/nGee7mb409TfBVBHDivG0kgeSKCKjWhtY3CggKvYq6TYnOCnLeFvBJLfo
 a+LXTKoaE1wdwUGJsXA/8m9AKGSzaQI+JlsKQAm1pv4CAfad1xCdPUD7VvBDtUN3l+3Xh6tar10
 FIhBo8RdO1k5vz5ouLf2bSOsSQZd7pLZdu9dAk5rUdTt5pRbd5XQTzQtfog+y3Ms31KLiinCCQA
 E3c3rDYybuy27WYqYXhaMpTTQ+VKXeQ0tHNmSF/zzFtu2tvG3SYz4mqCugLxP6U+GFrIPzlF6VV
 cMaQSlNPm5rpYfTy5R/rhcYytIm0Ksyof2ivpts=
X-Received: by 2002:a17:90b:3b44:b0:3b4:9d6:5be1 with SMTP id
 98e67ed59e1d1-3b8c95b1b59mr11868887a91.4.1797216029650; 
 Sun, 13 Dec 2026 18:40:29 -0800 (PST)
Received: from ehlo.thunderbird.net ([66.23.165.139])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ea448ad718sm2180710b3a.11.2026.12.13.18.40.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 18:40:29 -0800 (PST)
Date: Mon, 14 Dec 2026 10:40:24 +0800
From: Adam Azuddin <azuddinadam@gmail.com>
To: gollusciolorenzo@gmail.com,
 Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
CC: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_drm/msm/dsi/phy=3A_Unprepa?=
 =?US-ASCII?Q?re_iface_clock_across_system_suspend?=
User-Agent: Thunderbird for Android
In-Reply-To: <20261213-drm-msm-dsi-phy-s2idle-iface-clk-v1-1-b5069d3abf52@gmail.com>
References: <20261213-drm-msm-dsi-phy-s2idle-iface-clk-v1-1-b5069d3abf52@gmail.com>
Message-ID: <9C524CA4-FE97-46C7-B497-52C16317A028@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14 December 2026 6:44:41=E2=80=AFam MYT, Lorenzo Golluscio via B4 Relay =
<devnull+gollusciolorenzo=2Egmail=2Ecom@kernel=2Eorg> wrote:
>From: Lorenzo Golluscio <gollusciolorenzo@gmail=2Ecom>
>
>Commit 0b3ccb76b95b ("drm/msm/dsi: Fix 14nm DSI PHY PLL Lock issue") move=
d
>the DSI PHY "iface" clock to pm_clk so CCF runtime PM toggles it before
>PLL clock operations without acquiring prepare_lock=2E
>
>Because pm_clk_add() prepares the clock at probe and pm_clk_suspend() onl=
y
>calls clk_disable(), the iface clock stays prepared across system suspend=
=2E
>On Qualcomm RPMh platforms (such as SM8750), disp_cc_mdss_ahb_clk descend=
s
>from bi_tcxo, so keeping it prepared pins RPMh xo=2Elvl at 3 throughout
>s2idle and blocks XO shutdown and deep sleep states=2E
>
>Manage the iface clock directly instead of using pm_clk:
>- Prepare iface_clk once at probe (with a devm cleanup action) and keep
>  runtime PM callbacks spinlock-only (clk_enable()/clk_disable()) so CCF
>  provider runtime PM cannot deadlock on prepare_lock=2E
>- In LATE_SYSTEM_SLEEP_PM_OPS, call pm_runtime_force_suspend() and
>  unprepare iface_clk on suspend, and re-prepare it before
>  pm_runtime_force_resume() on resume=2E
>
>Tested on OnePlus Pad 3 (SM8750): bi_tcxo drops to zero prepared consumer=
s
>(xo=2Elvl=3D0) during s2idle across repeated suspend/resume cycles=2E
>
>Fixes: 0b3ccb76b95b ("drm/msm/dsi: Fix 14nm DSI PHY PLL Lock issue")
>Cc: stable@vger=2Ekernel=2Eorg
>Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail=2Ecom>
>---
>Tooling note: AI assistance was used during root-cause audit and patch
>drafting; all changes, cross-config build checks, and runtime s2idle
>verification on OnePlus Pad 3 (SM8750) were reviewed and verified by me=
=2E
>---
> drivers/gpu/drm/msm/dsi/phy/dsi_phy=2Ec | 94 +++++++++++++++++++++++++++=
++++----
> drivers/gpu/drm/msm/dsi/phy/dsi_phy=2Eh |  2 +
> 2 files changed, 85 insertions(+), 11 deletions(-)
>
>diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy=2Ec b/drivers/gpu/drm/ms=
m/dsi/phy/dsi_phy=2Ec
>index a14e71d8c=2E=2Eef3ecaf99 100644
>--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy=2Ec
>+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy=2Ec
>@@ -3,9 +3,9 @@
>  * Copyright (c) 2015, The Linux Foundation=2E All rights reserved=2E
>  */
>=20
>+#include <linux/clk=2Eh>
> #include <linux/clk-provider=2Eh>
> #include <linux/platform_device=2Eh>
>-#include <linux/pm_clock=2Eh>
> #include <linux/pm_runtime=2Eh>
> #include <dt-bindings/phy/phy=2Eh>
>=20
>@@ -610,6 +610,16 @@ static int dsi_phy_get_id(struct msm_dsi_phy *phy)
> 	return -EINVAL;
> }
>=20
>+static void dsi_phy_unprepare_iface_clk(void *data)
>+{
>+	struct msm_dsi_phy *phy =3D data;
>+
>+	if (phy->iface_prepared) {
>+		clk_unprepare(phy->iface_clk);
>+		phy->iface_prepared =3D false;
>+	}
>+}
>+
> static int dsi_phy_driver_probe(struct platform_device *pdev)
> {
> 	struct msm_dsi_phy *phy;
>@@ -682,18 +692,25 @@ static int dsi_phy_driver_probe(struct platform_dev=
ice *pdev)
>=20
> 	platform_set_drvdata(pdev, phy);
>=20
>+	phy->iface_clk =3D devm_clk_get(dev, "iface");
>+	if (IS_ERR(phy->iface_clk))
>+		return dev_err_probe(dev, PTR_ERR(phy->iface_clk),
>+				     "Unable to get iface clk\n");
>+
>+	ret =3D clk_prepare(phy->iface_clk);
>+	if (ret)
>+		return dev_err_probe(dev, ret,
>+				     "Unable to prepare iface clk\n");
>+
>+	phy->iface_prepared =3D true;
>+	ret =3D devm_add_action_or_reset(dev, dsi_phy_unprepare_iface_clk, phy)=
;
>+	if (ret)
>+		return ret;
>+
> 	ret =3D devm_pm_runtime_enable(dev);
> 	if (ret)
> 		return ret;
>=20
>-	ret =3D devm_pm_clk_create(dev);
>-	if (ret)
>-		return ret;
>-
>-	ret =3D pm_clk_add(dev, "iface");
>-	if (ret < 0)
>-		return dev_err_probe(dev, ret, "Unable to get iface clk\n");
>-
> 	if (phy->cfg->ops=2Epll_init) {
> 		ret =3D phy->cfg->ops=2Epll_init(phy);
> 		if (ret)
>@@ -710,8 +727,63 @@ static int dsi_phy_driver_probe(struct platform_devi=
ce *pdev)
> 	return 0;
> }
>=20
>+/*
>+ * DSI PHY is a clock provider whose PLL clocks trigger runtime PM on th=
is
>+ * device under CCF's prepare_lock=2E Keep runtime PM callbacks spinlock=
-only
>+ * and drop the prepare count only across late system suspend so parent =
RPMh
>+ * clocks such as BI_TCXO can enter low-power states during s2idle=2E
>+ */
>+static int dsi_phy_runtime_suspend(struct device *dev)
>+{
>+	struct msm_dsi_phy *phy =3D dev_get_drvdata(dev);
>+
>+	clk_disable(phy->iface_clk);
>+
>+	return 0;
>+}
>+
>+static int dsi_phy_runtime_resume(struct device *dev)
>+{
>+	struct msm_dsi_phy *phy =3D dev_get_drvdata(dev);
>+
>+	return clk_enable(phy->iface_clk);
>+}
>+
>+static int dsi_phy_suspend(struct device *dev)
>+{
>+	struct msm_dsi_phy *phy =3D dev_get_drvdata(dev);
>+	int ret;
>+
>+	ret =3D pm_runtime_force_suspend(dev);
>+	if (ret)
>+		return ret;
>+
>+	if (phy->iface_prepared) {
>+		clk_unprepare(phy->iface_clk);
>+		phy->iface_prepared =3D false;
>+	}
>+
>+	return 0;
>+}
>+
>+static int dsi_phy_resume(struct device *dev)
>+{
>+	struct msm_dsi_phy *phy =3D dev_get_drvdata(dev);
>+	int ret;
>+
>+	if (!phy->iface_prepared) {
>+		ret =3D clk_prepare(phy->iface_clk);
>+		if (ret)
>+			return ret;
>+		phy->iface_prepared =3D true;
>+	}
>+
>+	return pm_runtime_force_resume(dev);
>+}
>+
> static const struct dev_pm_ops dsi_phy_pm_ops =3D {
>-	SET_RUNTIME_PM_OPS(pm_clk_suspend, pm_clk_resume, NULL)
>+	RUNTIME_PM_OPS(dsi_phy_runtime_suspend, dsi_phy_runtime_resume, NULL)
>+	LATE_SYSTEM_SLEEP_PM_OPS(dsi_phy_suspend, dsi_phy_resume)
> };
>=20
> static struct platform_driver dsi_phy_platform_driver =3D {
>@@ -719,7 +791,7 @@ static struct platform_driver dsi_phy_platform_driver=
 =3D {
> 	=2Edriver     =3D {
> 		=2Ename   =3D "msm_dsi_phy",
> 		=2Eof_match_table =3D dsi_phy_dt_match,
>-		=2Epm =3D &dsi_phy_pm_ops,
>+		=2Epm =3D pm_ptr(&dsi_phy_pm_ops),
> 	},
> };
>=20
>diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy=2Eh b/drivers/gpu/drm/ms=
m/dsi/phy/dsi_phy=2Eh
>index f5d3e806f=2E=2E376f0e9e6 100644
>--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy=2Eh
>+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy=2Eh
>@@ -96,6 +96,7 @@ struct msm_dsi_dphy_timing {
>=20
> struct msm_dsi_phy {
> 	struct platform_device *pdev;
>+	struct clk *iface_clk;
> 	void __iomem *base;
> 	void __iomem *pll_base;
> 	void __iomem *reg_base;
>@@ -123,6 +124,7 @@ struct msm_dsi_phy {
> 	struct clk_hw_onecell_data *provided_clocks;
>=20
> 	bool state_saved;
>+	bool iface_prepared;
> };
>=20
> /*
>
>---
>base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
>change-id: 20261213-drm-msm-dsi-phy-s2idle-iface-clk-8ff9eedd6a83
>
>Best regards,
>-- =20
>Lorenzo Golluscio <gollusciolorenzo@gmail=2Ecom>
>
>

Hi Lorenzo,

I believe similar patch has been applied to msm-next [1]=2E

Would you mind applying the patch and see if the issue is fixed on your bo=
ard?

[1] https://lore=2Ekernel=2Eorg/dri-devel/20261006-dsi-ahb-clk-suspend-fix=
-v1-1-67da848e1b0a@oss=2Equalcomm=2Ecom/

Best regards,
Adam
