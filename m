Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59124606A321
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Va9SyUX0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C3BB510E8A7;
	Fri, 25 Dec 2026 23:30:13 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97E2810E892
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:30:00 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso32544805e9.0
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 15:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798241399; x=1798846199; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=j4l9PHKj+GUT/LGWbGwPgFbIVE100xe8JDRakkWseyo=;
 b=Va9SyUX0VYbg1Zzg6xI3KoC//JrZeu1a6vYBZtsLkNEmJJzORlwLln+ZVRI8DavDXx
 APKcYnkdms7LFszbp8yiyawmCByHRYhq3LGrRZZb3wHmJBQLhpgZbE/SUtLigUurtKJ7
 BzB8A/5phvaPWdsXXGhvScpR5HwcLf8qHoIKZHKg1nJ2QtRF5HsQlogvhskvMoVF1B6x
 pPAtXBiwwo0pwxyHC9btzC9ySxixhZN8agQyAR0AK4MkccOg5ouXXeUJjXjlQWcSoWd8
 WQ/AnW2OVhzCPreDyui+bZLX57eLwAIHj67Jw6mQsk2MK+TxPxVeTUm4y5q97xmYSEUX
 Zn0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798241399; x=1798846199;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=j4l9PHKj+GUT/LGWbGwPgFbIVE100xe8JDRakkWseyo=;
 b=rFhTPr6l2OJqYbpd3By1xzDy3shor09EvpRIOWDtniPLHNFKYqErMaO+k5O3RwZlZ7
 PzJ/HfahluJkYkgv9gx9ktVsIEk1+urBIvLj22vUABGO7xl85R7jOcnDQBwCi2977XQw
 kAoSNzJO5CZwaQIXEmeaDZ76njJM6doAppUt3SJoYHXAZObg6v8tmpTkSg6H0gGRkIRX
 4dtCfKB4o992AxjDFZUQ9mrgIdOltUBV+qp0JhFLgia5rr/Nyozlg3rnkFPFZ9zlPSaK
 HnYmGExo/a3gio7T0C+jkGi+rb1otS1zh0BapwfW+JeBPsJtuvRBJt5RK9EYgTP0wL+J
 6QXQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHYC0BFLBaw4vP737WIMF0bwshtVQRnHa/kax8NZtro+jNbwclywelz88xrFwpWDQfLgSbrPHNTW/o=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHs2bTkSM9DLOSlpQZwqZ5C7c3dptQvB8qHbKvDwFJrlA8rIUmW
 zbpag789U2188ra0jZl2a45oqXpIGCFZ2nLYx7RBQ3A7lxJvkgP+ois=
X-Gm-Gg: AZFdTZcmCqp39Xvc85PNNB8AANBHH23Bab7s+TVETSxOvsvbMtNiHi/ILLlQPzAXvwR
 5WhOUebukZDL/HCPMpHp3HNWDS+jGAyvQm4PKyBTGC4Y+86y69Vsekc27Fgt46jCehuzUaUnUfq
 Sr7mv1RqsCYCo56U2ll7dsjQkarzE3SwbX8P0VwD+JVCPzz3gGgGvKcBZyCk3YEX6+MwGCikVAD
 8k9ffAv8ti+8EqmravjNPI8nH8E/jizYDycxkFLdVbxMrOpZjzFu2UJ05Br57U2X0Qdx2urEKAm
 Qe/OS5gn2IbgAzAHcEDXRTaWJIg79V9+frL1/5VgN56Y1lZMzKN8iDBDXJcO6eLeituUPAlleNz
 U102Lg8RiVieYYnDI2ulzlO06SMXykJQN+w00jpbpbIgMgeTdpSM4rggOhMAiK7vdkskrozKej6
 H2i2EEty2L/3BaCeMkl8ExU9a8U4Eme+bNb/ShQZLOD+ztUBuNfBn9QZyChO4BGfAsm1bRfMTlF
 wzY6PPvWZFsf3reGp2J17SduPW259ZjoqRxTfJTk1Sl1yI3JXgv6zhTnzi9BsdYkxlF6ZbIfbda
 xWJQTEUIu4tQo3I42sHTvKO7/V7qzPbgOc/4o0vG/uj33XyTA0dDmsdFmdz3oyW27+ZF/ybZQ7q
 WC+q/ZpD7gyvZQkPklg==
X-Received: by 2002:a05:600c:8709:b0:4bd:bba8:3ca1 with SMTP id
 5b1f17b1804b1-4bdcf88fc41mr215156465e9.3.1798241399013; 
 Fri, 25 Dec 2026 15:29:59 -0800 (PST)
Received: from gm-5411 ([193.207.99.255]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f74adsm517064325e9.14.2026.12.25.15.29.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 15:29:58 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
 Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
 Stephen Boyd <swboyd@chromium.org>,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v4 6/6] drm/msm/dp: dispatch native IRQ_HPD directly to
 msm_dp_irq_hpd_handle()
Date: Sat, 26 Dec 2026 00:29:36 +0100
Message-ID: <20261225232936.23323-7-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225232936.23323-1-gianfranco.mariotti94@gmail.com>
References: <20261225232936.23323-1-gianfranco.mariotti94@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

msm_dp_display_irq_thread() currently routes DP_DP_IRQ_HPD_INT_MASK
through drm_bridge_hpd_notify(..., connector_status_connected),
expecting msm_dp_bridge_hpd_notify() to see ISR_IRQ_HPD_PULSE_COUNT in
REG_DP_DP_HPD_INT_STATUS.

Because an IRQ_HPD short pulse only lasts 0.5-1.0 ms, the status bits
have already returned to DP_DP_HPD_STATE_STATUS_CONNECTED by the time
the threaded handler runs, so the pulse is misrouted to
msm_dp_hpd_plug_handle() instead of msm_dp_irq_hpd_handle().

Call msm_dp_irq_hpd_handle() directly for DP_DP_IRQ_HPD_INT_MASK and
remove the dead ISR_IRQ_HPD_PULSE_COUNT check from
msm_dp_bridge_hpd_notify(). When a branch device signals
DS_PORT_STATUS_CHANGED (or DP_TEST_LINK_VIDEO_PATTERN requests a mode
update), update the downstream sink state, refresh connector->status and
epoch_counter under mode_config.mutex and dp->plugged_lock, and send
drm_kms_helper_connector_hotplug_event().

Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 85 ++++++++++++++++++++---------
 1 file changed, 59 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index db43777eaad9..e66b462d30d6 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -15,6 +15,7 @@
 #include <drm/display/drm_dp_aux_bus.h>
 #include <drm/display/drm_hdmi_audio_helper.h>
 #include <drm/drm_edid.h>
+#include <drm/drm_probe_helper.h>
 
 #include "msm_drv.h"
 #include "msm_kms.h"
@@ -556,35 +557,71 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 	return msm_dp_hpd_unplug_handle_locked(dp);
 }
 
+static int msm_dp_display_handle_ds_port_status(struct msm_dp_display_private *dp)
+{
+	int rc = 0;
+
+	if (dp->link->sink_count) {
+		rc = msm_dp_display_process_hpd_high(dp);
+		if (!rc)
+			return 0;
+	}
+
+	msm_dp_display_clear_downstream_sink(dp);
+
+	return rc == -ENOTCONN ? 0 : rc;
+}
+
 static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
 {
+	struct drm_connector *connector = NULL;
+	bool notify_hpd = false;
 	u32 sink_request;
 	int rc = 0;
 
-	guard(mutex)(&dp->plugged_lock);
-
-	/* irq_hpd can happen at either connected or disconnected state */
-	drm_dbg_dp(dp->drm_dev, "Before, type=%d, sink_count=%d\n",
-			dp->msm_dp_display.connector_type,
-			dp->link->sink_count);
-
-	/* check for any test request issued by sink */
-	rc = msm_dp_link_process_request(dp->link);
-	if (!rc) {
-		sink_request = dp->link->sink_request;
-		drm_dbg_dp(dp->drm_dev, "sink_request=%d\n", sink_request);
-		if (sink_request & DS_PORT_STATUS_CHANGED) {
-			rc = msm_dp_display_process_hpd_high(dp);
-			if (rc == -ENOTCONN)
-				msm_dp_display_clear_downstream_sink(dp);
-		} else {
-			rc = msm_dp_display_handle_irq_hpd(dp);
+	scoped_guard(mutex, &dp->plugged_lock) {
+		if (!dp->plugged)
+			return 0;
+
+		/* irq_hpd can happen at either connected or disconnected state */
+		drm_dbg_dp(dp->drm_dev, "Before, type=%d, sink_count=%d\n",
+			   dp->msm_dp_display.connector_type,
+			   dp->link->sink_count);
+
+		/* check for any test request issued by sink */
+		rc = msm_dp_link_process_request(dp->link);
+		if (!rc) {
+			sink_request = dp->link->sink_request;
+			drm_dbg_dp(dp->drm_dev, "sink_request=%d\n",
+				   sink_request);
+			if (sink_request & DS_PORT_STATUS_CHANGED) {
+				rc = msm_dp_display_handle_ds_port_status(dp);
+				notify_hpd = true;
+			} else {
+				rc = msm_dp_display_handle_irq_hpd(dp);
+				if (sink_request & DP_TEST_LINK_VIDEO_PATTERN)
+					notify_hpd = true;
+			}
 		}
+
+		connector = dp->msm_dp_display.connector;
+
+		drm_dbg_dp(dp->drm_dev, "After, type=%d, sink_count=%d\n",
+			   dp->msm_dp_display.connector_type,
+			   dp->link->sink_count);
 	}
 
-	drm_dbg_dp(dp->drm_dev, "After, type=%d, sink_count=%d\n",
-			dp->msm_dp_display.connector_type,
-			dp->link->sink_count);
+	if (notify_hpd && connector) {
+		scoped_guard(mutex, &connector->dev->mode_config.mutex) {
+			guard(mutex)(&dp->plugged_lock);
+			connector->status =
+				(dp->plugged && dp->link->sink_count) ?
+				connector_status_connected :
+				connector_status_disconnected;
+			connector->epoch_counter++;
+		}
+		drm_kms_helper_connector_hotplug_event(connector);
+	}
 
 	return rc;
 }
@@ -1162,10 +1199,8 @@ static irqreturn_t msm_dp_display_irq_thread(int irq, void *dev_id)
 		drm_bridge_hpd_notify(dp->msm_dp_display.bridge,
 				      connector_status_connected);
 
-	/* Send HPD as connected and distinguish it in the notifier */
 	if (hpd_isr_status & DP_DP_IRQ_HPD_INT_MASK)
-		drm_bridge_hpd_notify(dp->msm_dp_display.bridge,
-				      connector_status_connected);
+		msm_dp_irq_hpd_handle(dp);
 
 	ret = IRQ_HANDLED;
 
@@ -1875,8 +1910,6 @@ void msm_dp_bridge_hpd_notify(struct drm_bridge *bridge,
 		if (hpd_link_status == ISR_HPD_REPLUG_COUNT) {
 			msm_dp_hpd_unplug_handle(dp);
 			msm_dp_hpd_plug_handle(dp);
-		} else if (hpd_link_status == ISR_IRQ_HPD_PULSE_COUNT) {
-			msm_dp_irq_hpd_handle(dp);
 		} else {
 			msm_dp_hpd_plug_handle(dp);
 		}
-- 
2.50.1

