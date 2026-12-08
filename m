Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89999606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NjE61n+Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I9WLbKRI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E4E7A10F9A2;
	Tue,  8 Dec 2026 11:08:31 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5199810F997
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:08:20 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B866U5L4098312
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 11:08:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 BAi2HcCoZPfm9u5f0TkEdIqemPvU82GyDy76tqb1lBI=; b=NjE61n+Y9NPJ41O6
 3WzGmbBmUKx7V39H4zI0yYZqPMKnDEKfVcmzWETmGX+BkO9Amz2ciUnIW4a7c1JQ
 9sXzXafHD/1W6H0j1aaipORDKxg1Rd/r3mw4iEPVOnUwNozOMSufUJ32R8uL0PS6
 Q9saY10hy4t42MmjK71CjSE10Kc+EtmDhhm0qCBceal0Za9ouomiAI56Npz4Rwhw
 MN403G4E8g7HaqHnJg+Z9TQhCTuAbj/FxkK3Soq5XnyFvxOJUWZgLX9MhJtjJowQ
 LxhSJFp5an+bkPL2XkyvT4F/vjTp+NXr4mxPdAL/y2XX/d82mfGhBW3+GIxWosDb
 slhiig==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fjmc2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:08:19 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94961511b61so734478885a.3
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 03:08:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796728099; x=1797332899;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BAi2HcCoZPfm9u5f0TkEdIqemPvU82GyDy76tqb1lBI=;
 b=I9WLbKRIp5bwHPv6SPXoMI0Y5HpsEGXvATS+eroVWqN4oGoFYyh8e+znw/YcgL+LNK
 u9KPxsh8RXPAHANdBz+1hiF5ZMWYeMdtv3JxKVxPQ0kqpBVG7wQ3aBrCM13gID2Y8U+A
 aUQjtluxvUrQu0zGn+KtenL0FzTQrJl+BUUsfXNlt9/3U6VTFHpb4PCoP+hq+Om0DeTc
 zKeDypSVgz9Ny7KU4/aBVD6v6x4a7I0LfMjC81xTXeoTBvOtDWJa4m0AMq2zfhP3vG08
 AiG7CEgFtZ5O/MXgx3F0Varrmi2NfICIsSjZ14s8LXudnRL+KM9jWNTkCmhdAvS6TLlb
 j4Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796728099; x=1797332899;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BAi2HcCoZPfm9u5f0TkEdIqemPvU82GyDy76tqb1lBI=;
 b=1iCc3Z4aeLIIvjToEecpmzqWCBmpFaThRYaeCJWGwLGyyPRXEy1mMOfNJDpToZSVQv
 IjypaZH0hR2k1RYUyUsaRYfrCl20Big5gCjW3kEUNhEp6FbM1EDpcQx0VP58FjHo4BB3
 9Qw/LzbQu125I5S83zuMzecHRLJsC5X5zJi/2LvYCOjt+JiRWtb0UUDAdLsHDMkK8awI
 +Mb0yuGgw3Lm08D6BVLElcKvXoSQuorVBGCCqA5uZKVh34AAqkKMUUYuXsAvrjY0mNHi
 P6c2FoEOESfTfEKB66ZQLt8VwKxmJMByPys/vxAtv3cOteoGY5SfRKYexyoBIHOkYQ+7
 bZPQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHFB9x7Zm4R66nnXR6HiWWs8aCwOBso1Bw+v5Tx88PJhzIrIIwHYZXFohAEs6Fb9gcWG31H00ciWVo=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z80XmEmyiVdhM41B8RAmp7jCuq4XpW88YBzVNIsNc5+AKn4QMtN
 UNfL8LUnL3sYlu1C9ZyQa+YU7WyWFqlc/T8R2A1sfLR7y+imEFyvjWCTskd1IH+FlalVjWd2BNp
 jfHiJ94psiyfLtmovM2+9rp72o9dtdHFquRPUwPa3qLCKUMCyJnRi++9kjrTd67bk18v+xek=
X-Gm-Gg: AZFdTZc7/BAf5i9AhE3spUKIcK4XSst73tAtIOOICpo2i1cbM5MbP2CcYAG8DUo3a+f
 gvuekiC7UCswbwyKGjDQadkyUzskDXdyOoT1VKJySkGU/GsvIhswP6fA5kf6N6LRfJKL2d2fZge
 OnYf2zj7fA2kij+jHJgMJByZXQjo8SfgwVLZUwtABwXi6ba1JVBZNm0jvk7Js2kXl2UUAKw+4JN
 y3BhItlP3CdE4Plx0Fho/Kksvr+Hq64/4OQJLe+eP/Phxc/BNOB9z7V5q00U8GzAX7NYMWV667D
 9jiW1UyKQYyqrd7K0swVyUKosNuHn3DIVIKhbs2hammgqmhknR355m9FVEGpey8ZKiYzUuYsdcO
 t7LBwRc0J9rK+nCnmfInDH6GrbziFvc1AlrNS8G2p7MQZcx2iO6DXqnCjlBUUQ5YBwUx9/Tz7fc
 849XKz7BN4zLCFp3dutiYS4l6N1OUVeLntxwwx
X-Received: by 2002:a05:620a:3710:b0:949:6bee:1b4a with SMTP id
 af79cd13be357-94a82de66e7mr2065132085a.64.1796728098607; 
 Tue, 08 Dec 2026 03:08:18 -0800 (PST)
X-Received: by 2002:a05:620a:3710:b0:949:6bee:1b4a with SMTP id
 af79cd13be357-94a82de66e7mr2065129085a.64.1796728098036; 
 Tue, 08 Dec 2026 03:08:18 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.08.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:08:17 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:54 +0800
Subject: [PATCH v10 30/31] drm/msm/dp: suspend and resume the MST topology
 across system sleep
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-msm-dp-mst-v10-30-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Joonhoe Kim <26rote@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=5041;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=m6IBDL1aoJyS4pDknI/xpSIoHu4nNqnlwAYSSB5/h7k=;
 b=r6If1ksuHXXWaCvdvd/7gPjlI+t7lIbAmn85q+nZ45e5JmWdKBY32r+C/hxvM3wAN14ta03Go
 7FBmhQ5ZXDqCD3T66wnLX5kJT4kCrrFqgyUh40QaMt1X2RBNsRG4+RQ
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-GUID: udz1rK7Qu4gB41ubHR-NJh0xDJ6ng_sr
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17e523 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=UlgM9rMqOliUWA4Fwf4A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXzWTnEISJW+Dc
 I5SuQ9+yflcDWF8zYGXw1k9HhetA3qtN0RWqDYQ6cjNOAzfDwl5+SRGlK1HrxeS3aB/hdOcdYPZ
 H/4+w3B9iK0QE9tAgm8nnbiyXGf4wiU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX6s/2KvpHdrNn
 RBs4c7Pf+Wc/nJ5Z0nxV9uthi/im9o47Rbn77GTD3o3ZKTDvJ2tYR4wKT4TBfQeuMd5ECIqQZkB
 eg8AV+tFHrA84DAZigq8wiCx2l3VRcRJEg9ALjF8XR8i3c45nOrLFDfW11p8cFssMnQhgItzMtC
 6itB0KXPXW0r82fr3dwlRasMTdEj5yMKSrlRNKHxDNQYOxvqXsSw/zW/GrdB69JtqWvMsFS+x8x
 B2NY5tqUjmKTu0hIQOqrUv1UJFTsCcx2exzSw+szz6fEAKHCcwoWjicgHUw5XWTREWEVWPPzc74
 A07iqaTOFac5fCzHE2eW5EC/IHI1P/xKfNsF0Sf5TL2wHKvYccag+ah3GkO7hySHLRbgBxP4EF6
 QOCPNIvROciyXYw1oENOIRANpCT16Ln+WkOdvXhJmA0i6CGetycxm3qLv5Q70z6hYBG8GrBetnA
 krxTtZozC5GYvqqFeFg==
X-Proofpoint-ORIG-GUID: udz1rK7Qu4gB41ubHR-NJh0xDJ6ng_sr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Joonhoe Kim <26rote@gmail.com>

The MST topology manager is not suspended or resumed across system
sleep. Its work keeps running while the controller is powered down, and
on resume the streams are restored on a topology that may no longer
match the hardware, e.g. if the branch device lost power or was
unplugged during suspend.

Suspend the topology manager in the DP system suspend path and resume
it before the display state is restored. All streams have already been
disabled by the DRM device's .prepare at that point.

While MST is active the PHY is kept initialized so that AUX can read
sideband messages. Release it while the topology manager is suspended
and initialize it again before the manager is resumed.

If the topology cannot be resumed, handle it as an unplug and send a
hotplug event.

Signed-off-by: Joonhoe Kim <26rote@gmail.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 59 +++++++++++++++++++++++++++++++++++--
 drivers/gpu/drm/msm/dp/dp_mst_drm.c | 14 +++++++++
 drivers/gpu/drm/msm/dp/dp_mst_drm.h |  2 ++
 3 files changed, 73 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 1e34345d124a..0993423e2c74 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -732,6 +732,9 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 	if (msm_dp_display->is_edp)
 		msm_dp_hpd_plug_handle(dp);
 
+	if (!msm_dp_display_is_plugged(msm_dp_display))
+		return -ENOTCONN;
+
 	/* Serialized by modeset lock or mst_lock. */
 	if (msm_dp_display->link_ready)
 		return 0;
@@ -1510,10 +1513,62 @@ static int msm_dp_pm_runtime_resume(struct device *dev)
 	return 0;
 }
 
+static int msm_dp_pm_suspend(struct device *dev)
+{
+	struct msm_dp_display_private *dp = dev_get_dp_display_private(dev);
+	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
+	bool mst_active;
+
+	scoped_guard(mutex, &dp->plugged_lock)
+		mst_active = msm_dp_display->mst_active;
+
+	if (mst_active) {
+		msm_dp_mst_suspend(msm_dp_display);
+
+		scoped_guard(mutex, &dp->plugged_lock) {
+			if (!drm_WARN_ON(dp->drm_dev, msm_dp_display->link_ready))
+				msm_dp_display_host_phy_exit(dp);
+		}
+	}
+
+	return pm_runtime_force_suspend(dev);
+}
+
+static int msm_dp_pm_resume(struct device *dev)
+{
+	struct msm_dp_display_private *dp = dev_get_dp_display_private(dev);
+	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
+	bool mst_active;
+	int ret;
+
+	ret = pm_runtime_force_resume(dev);
+	if (ret)
+		return ret;
+
+	scoped_guard(mutex, &dp->plugged_lock) {
+		mst_active = msm_dp_display->mst_active;
+		if (mst_active)
+			msm_dp_display_host_phy_init(dp);
+	}
+
+	if (!mst_active || msm_dp_mst_resume(msm_dp_display) >= 0)
+		return 0;
+
+	drm_dbg_dp(dp->drm_dev, "Failed to resume MST topology\n");
+
+	msm_dp_hpd_unplug_handle(dp);
+
+	scoped_guard(mutex, &dp->plugged_lock)
+		msm_dp_display_host_phy_exit(dp);
+
+	drm_kms_helper_hotplug_event(dp->drm_dev);
+
+	return 0;
+}
+
 static const struct dev_pm_ops msm_dp_pm_ops = {
 	SET_RUNTIME_PM_OPS(msm_dp_pm_runtime_suspend, msm_dp_pm_runtime_resume, NULL)
-	SET_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend,
-				pm_runtime_force_resume)
+	SET_SYSTEM_SLEEP_PM_OPS(msm_dp_pm_suspend, msm_dp_pm_resume)
 };
 
 static struct platform_driver msm_dp_display_driver = {
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
index a551602a8b72..99516ae6e645 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -478,6 +478,20 @@ int msm_dp_mst_attach_encoder(struct msm_dp *dp_display, unsigned int stream_id,
 	return 0;
 }
 
+void msm_dp_mst_suspend(struct msm_dp *dp_display)
+{
+	struct msm_dp_mst *mst = dp_display->msm_dp_mst;
+
+	drm_dp_mst_topology_mgr_suspend(&mst->mst_mgr);
+}
+
+int msm_dp_mst_resume(struct msm_dp *dp_display)
+{
+	struct msm_dp_mst *mst = dp_display->msm_dp_mst;
+
+	return drm_dp_mst_topology_mgr_resume(&mst->mst_mgr, true);
+}
+
 int msm_dp_mst_display_set_mgr_state(struct msm_dp *dp_display, bool state)
 {
 	struct msm_dp_mst *mst = dp_display->msm_dp_mst;
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.h b/drivers/gpu/drm/msm/dp/dp_mst_drm.h
index 4f2848c34fde..4e8c2443f101 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.h
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.h
@@ -13,6 +13,8 @@ void msm_dp_mst_mgr_destroy(struct msm_dp *dp_display);
 int msm_dp_mst_attach_encoder(struct msm_dp *dp_display, unsigned int stream_id,
 			      struct drm_encoder *encoder);
 int msm_dp_mst_display_set_mgr_state(struct msm_dp *dp_display, bool state);
+void msm_dp_mst_suspend(struct msm_dp *dp_display);
+int msm_dp_mst_resume(struct msm_dp *dp_display);
 void msm_dp_mst_display_hpd_irq(struct msm_dp *dp_display);
 unsigned int msm_dp_mst_get_max_streams(struct msm_dp *dp_display);
 

-- 
2.43.0

