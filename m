Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D160606A31C
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 07:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eN9RoN4+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A73EC10E2DD;
	Sun, 29 Nov 2026 07:26:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C885110E2DD;
 Sun, 29 Nov 2026 07:26:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 836BF44475;
 Sun, 29 Nov 2026 07:26:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1795937196;
 b=ywz0W1JAmVjUXSV4RhvbybWmhjyanZGFzvbdvP+e9JGd/gxMI2fxsZCQIO/01i4kAEUn
 XQ+MIE26COzk2GAD59gezeU72ewLMmbTSiEyNFDff0cL0axtnbmNwQ2EY+j1FWnb0qLpE
 1+Q0r/XcjNU733HkhEFBMFaWbJPpfMjgf2sx2dG1ObLoLSPH/xSC9VTWUW4vVGh31V8Uu
 uQxe7qwrVpJXVthMIyklBYKY+m3N50xUD0Bt+b+EZ5EYHFB1B9qo63wEbw8mfaS5dWow8
 UasIXcuoy7MK0+SOLCvcEZk/sX3GoHLtCR9gaPDY0yxeVanRb0kqiR5ZnKfDk3CAuJw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1795937196;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=I2cDOS37qi/B6jd4bIavDxi7gMDuEU+oAZoBM4T+eKY=;
 b=b0S6ai54Siw8/iMY10nZJ59lPVd3ZozNeBIJyne9cEyKBwe4u+mU203uST/Nj3HagRzR
 PI4whnbgmM9xHZ9go2zb86sFToYYI3dWmWJ1Axd6n1aMnmu5mBGzqHRO39Iz4y234yrvu
 cAH8tdwHnwfm+OF/8KbDNaz7wHqRjyMAtjDdxZsP+NOaynduEObMBorW0IuwSaAdCtjM0
 nxdkP1vjxai5nimE+BbN7I0HxBOtT2qtiveGYDEXEriuIpJlig+4ne5L9N8VMRd2/QRg6
 NlRlb/qGSS8dgQqc2SsYCKFGzjU6GdMWcTIWR6V4DNDlRxWAtEf2YPU5iPhn0ZP2Zsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 875DA1F00898;
 Sun, 29 Nov 2026 07:26:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1795937196;
 bh=I2cDOS37qi/B6jd4bIavDxi7gMDuEU+oAZoBM4T+eKY=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=eN9RoN4+Y02iAY6/qUXhRT2FhFHVR0wX6xrf8im6hCS4OVsKhzPywWrksPgFx1IZ1
 ezQNGpI5EvTsunBxmInmqsmZh6eb8+IbH8Up3YqNN8gP9/ObpFtRlqXsS+a8Inj2q7
 e+8eahvk/89bmTk0RzfdUZBhdFxNvz4mk/na+wun27UP2JnIHH/NVGDH9hrFlrt0bT
 TMtl5+GFrofJjxmfKvGjTCxJXY328pS0Zkkrty1Zz1UNlSJagKfiidzfcplw10kOGe
 hyUpigS7ManI+ctaTkiUunx2wULw1j6ifVopER+wL6eyuUYLuTri/8itEYLJnaX9Gx
 wzyEDcRVUcToA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D9DC54E382;
 Sun, 29 Nov 2026 07:26:25 +0000 (UTC)
From: Arina Kharlamova via B4 Relay
 <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:26:23 +0400
Subject: [PATCH] drm/msm/hdmi: Do not put runtime PM in detect_reg() when
 resume fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261129-s2p-c04-v1-1-3eeebb302b72@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDVpmxJcRSy0HYwF0kEk0rsrl
 l/yv3cDYyBkaLIbAp7EtC4JKs/ATf0yoiCfDFrqUildC9abcNIIY33l+9qownhI9RZwoOt7arv
 ffNgZ3f7OIcYHIcaWtWsAAAA=
X-Change-ID: 20261129-s2p-c04-4bd8da94154d
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937184; l=1680;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=qHCRxk+S+Fi/MMDBn8fpVw8gUIN7KlSmmXCpe3b2Od4=;
 b=kX05ueCKtflYTz7Js+2PeE3r8ADQiuyGjq2bAFzDU/UNVIlZGyjSyXJpA116iZeQxXehYAMnh
 yuCo2lVRCo9BumtFRkHqS73TOjUexr+TzPYvxS8a8SCO8QF0aXyl/V3
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Content-Transfer-Encoding: 7bit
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
Reply-To: arina.kharlamova@mbzuai.ac.ae
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

detect_reg() jumps to the out label when pm_runtime_resume_and_get()
fails and then calls pm_runtime_put(). The failed call did not take a
usage count, so this drops a reference owned by someone else, or warns
about an underflow.

Only read the status register and drop the reference when the resume
succeeded.

Fixes: 81aa83419706 ("drm/msm/hdmi: switch to pm_runtime_resume_and_get()")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/gpu/drm/msm/hdmi/hdmi_hpd.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_hpd.c b/drivers/gpu/drm/msm/hdmi/hdmi_hpd.c
index 2cccd9062584..03e33ece890a 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_hpd.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_hpd.c
@@ -157,13 +157,10 @@ static enum drm_connector_status detect_reg(struct hdmi *hdmi)
 	int ret;
 
 	ret = pm_runtime_resume_and_get(&hdmi->pdev->dev);
-	if (ret)
-		goto out;
-
-	hpd_int_status = hdmi_read(hdmi, REG_HDMI_HPD_INT_STATUS);
-
-out:
-	pm_runtime_put(&hdmi->pdev->dev);
+	if (!ret) {
+		hpd_int_status = hdmi_read(hdmi, REG_HDMI_HPD_INT_STATUS);
+		pm_runtime_put(&hdmi->pdev->dev);
+	}
 
 	return (hpd_int_status & HDMI_HPD_INT_STATUS_CABLE_DETECTED) ?
 			connector_status_connected : connector_status_disconnected;

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-c04-4bd8da94154d

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


