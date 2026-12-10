Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6BC5606C262
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UCXMaxyL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jgsOmMkq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B58410E391;
	Thu, 10 Dec 2026 10:03:18 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B174910E391
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 10:03:06 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BA6sW1P3135487
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 10:03:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=e/vFwidO22tIi65Goid7Ua
 CoCHNsLlU+yA1BxxFAqXE=; b=UCXMaxyL5k6vQD8gEGRIVHfntXyIAVxv8Q/79M
 G3RmysnYeUqvDBJznEBDu74DkjBM8syJC5jzbPdeynsBVQBa6M9BrhOYt8Sq4vsd
 zeMbreAnEjSG4B+54N7QdNOazzioJufK5QqPiy67nVzSBMyiKbtTNCfHHXUXu23o
 EMQFq68PKY4+dvWodjrZvI4iq4hxXj9BcfpukPjYhav2XtenojRAbOVmcy+Ezaqs
 QDj9yJAoaHfa99rNfAkcQ/sp9AC1sw9JQ8r9faN5MxCd+Rs+O4igSqoUPvn/YIRh
 Oxfvsul9vQqsyJ3+kR7nQ4wQnmqKPaR9XIz3gWwR6eJ1Kq9Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb523mdh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 10:03:05 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9308eafb465so400155885a.2
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 02:03:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796896985; x=1797501785;
 darn=lists.freedesktop.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=e/vFwidO22tIi65Goid7UaCoCHNsLlU+yA1BxxFAqXE=;
 b=jgsOmMkq8U7gg48F7ClDY3Q51lmH8X49DYuxErCf9Nz8DLjTul4mFJ1lmchfKdl0q3
 hT+SSA16BodQ+INvppi75oVwuim6D99XMy04jkMQw/TJa36oUPMfutGu14yIHhrycGSB
 aY7Li9H1Ca6/mpYmJ16W+GdO4kVOX33O1xWNFw9gS7u4HpP08Ge2W4q8CuJmCNLDhZuK
 0jwod4Xf3dEdslmh3nLAeTUIsG//hi3qmJgElGz/LmvacLvqKnH+5figSfrTb5gTKxqh
 GGwKgemEZkHCiFz3n0xY1JYeES4P2vzOQaE73Vt3kHA+7ohigX1ktnAIf7agiR5Z7HFC
 5ZZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796896985; x=1797501785;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=e/vFwidO22tIi65Goid7UaCoCHNsLlU+yA1BxxFAqXE=;
 b=rwdNBer1Z1sovL3yFIsfJZ+8eTx0T/z8iSv0+kY6/nSyz3xW31VaAjdO+7OhOHlE8k
 yD8bYUMWFLs6U0+JeNragdf62mHpJvP4CiBDVQFxG3f+KkSAVZ5rqr8R60+cpAOAR9kP
 c9dNaNjmetGtehZpT2D9E+TkLV/F/H8Yd9AornNc/LWWk650FR/naJT476iHPleZUb8l
 SA/ixrApjY1WvH9WJWEysfln0/GHaXn/8i1tACYHkHJmNgLkFFGaGmxju2bQyL0WdTZs
 JYqIQOep5qoRVcGn1RQYS+mU5xePpfN9YQlVPjguKJn2NkLoGAuTyfQ2io9LKnr2De72
 I5jw==
X-Forwarded-Encrypted: i=1;
 AL+hErE62vVnSQA1bmbKsusuWn6e4VoQzhmslL6uGYVOSjaOYfYxN2QHM638KoIaDkKKdk8o8tITvOuTmKg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/W2ZzvES1PTB4AIr8R77lTY2gwWNCfJXoNBuRoakw7H5BR0DzD
 ox2DPqu7y+5oFyZyU8wrVciKwcUvCsqaBZBB2mMZ3E+rXtxe0EwsnstNJYrriImZxfZbtgd6CBm
 0HwFv0cTi79TbEAk0Gl9rVv4rd5kEdQQ6t6OQxiKc7PARMk5bPcgxBVAXTgg+9Sb4oqITS/I=
X-Gm-Gg: AZFdTZds/8PAvndYwLf9/JP6GovS3Lcfn7HHd5JAtm47UjexAyZOLEo9dffPkqAQ30b
 estMjI38EPjUWtnLsDN1P0/d5ndeHXYsq3dmNhcLEz7HHkCajr/AWNq9ZKgmzJCtpcvB32kv15A
 d6b5jlRQ4YgbLvn8SALPIW3niIQ8iTs5hRISf+Cs7ouuJ9DVCEDqAfbZjTYsVhBGZJqehamnEYI
 H3F8UWZ9T9qpptfsGEUi3ir4kBmTIXGqEw+LprLh9LA/0jVH/qL0ADuS97EgNY7MZkAMbOPPHKo
 Gp8cieROkdtq87HvoCVSeLxMcZWbMTIHKQNoR3/RNFyfzTFpKJ1ZzJQF45yWbtJ835pr0KzP4pF
 D+G/HXhS6y6rcTMcltzs2GjG43JZT/ABSfDc8+kNeqE4ABsA7Fx157SRUtgdZCCVZUIN9C+Z5FM
 hHdIVuzv6hmb6nv5QfAIN1eVzCIpcI4B+G1BU=
X-Received: by 2002:a05:622a:2305:b0:55d:3350:d260 with SMTP id
 d75a77b69052e-55e7da21431mr81581561cf.22.1796896984796; 
 Thu, 10 Dec 2026 02:03:04 -0800 (PST)
X-Received: by 2002:a05:622a:2305:b0:55d:3350:d260 with SMTP id
 d75a77b69052e-55e7da21431mr81581081cf.22.1796896984287; 
 Thu, 10 Dec 2026 02:03:04 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55e7c41e7f2sm44396981cf.8.2026.12.10.02.02.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 02:03:04 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 18:02:48 +0800
Subject: [PATCH] drm/msm/dp: don't change the plugged state from .detect()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-msm-dp-prebootfix-v1-1-e41513b19782@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAMd4GmsC/yWNwQ6DIBBEf8XsuSSwgtX+SuNhkbXlgFiwTRPjv
 3dTj+9NZmaHyiVyhVuzQ+FPrDEvAubSwPSk5cEqBmFAjZ1Bo1WqSYVVrYV9ztscv2pmz4MbLHq
 NID2JRP837+PJhV9vmd5OCZ4qqymnFDe5coPu2VFrbGtDz1ab+aod6c5RcK2deuo8IsF4HD/8A
 pvtrwAAAA==
X-Change-ID: 20261210-msm-dp-prebootfix-febe95942b02
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, stable@vger.kernel.org,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796896979; l=3479;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=b8pvD/ljxolG/ngevfxGKDWOLYbDg0AsQXK6CrAPHdc=;
 b=hsQaAYYH0VScXRhazuSaD26qN9jIQIgHwDt8u2uzqDfCZ/yJx0eClRUFxR20f2kvnmOeF40xB
 0CsrpfcSbO1BWCsfBizSfVf5WJDb16e563X1JO1ECfbhoHiCVtVTlLa
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-GUID: CTscd25L7ACZ1iaM4J7DIPxPUewpyeZi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfX3v8xmIrSFukE
 ca6VzzsI9DzENxVhgpJEm4pnpR/ZTy7Ipt/TH55kz+6Yj1USW+OxIUQgS2sqOuaRB7CL1Lc0f2k
 mInRe68NOEOqG0bOCCjWWM+My+mWDNqJF4UMGt2i+xNx0hL50Ye+/FEgxGbiGizRrMR4mKW61Zo
 rGweljdy196kwNiUIuVNE1+r/BPraBvtf72uJPslHuZYwNXHk86ezcc2k8I3laDdTUzLPltNQYf
 TYUZemNOflQiDa2Gg1eUXbqIUqgjsPqZ6PRp66xa5Fqdh/WBBVGRVrvCiJgPIWnYQaD7F6TH0AF
 Q264U6nYyfUzGSW3gmo5y8DR9xvtxvB6wDPWfjNKUxUrHmGodEs0dCQegeh4lM4ffFkvRX0fPbx
 9Aan0FHFGABAwnP6mTAFvd6go5Uq9LrAfSfcZfOnVmnlqSM0YeUFlFQJOFxf7LkiM7ikwl3qNi+
 hZb+AJnFgiy58apLb5Q==
X-Proofpoint-ORIG-GUID: CTscd25L7ACZ1iaM4J7DIPxPUewpyeZi
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a78d9 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=XtaMisPU_QFAQ5yu0Z8A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfX5f8CYkzSI8Eo
 aGFTEPEqXzJWnkosQxH2P4+Q7+lZ6LECpFUrr/urtfsnZw/1cVJN8ETaMgUH/GF1ccIYi059saa
 5Ze8nTUs1nu8BtBBLnS/bARrTO1hjcY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100039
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

Since commit c354a5ff0cef ("drm/msm/dp: don't take extra references on
multiple plug events"), msm_dp_hpd_plug_handle() returns early when
dp->plugged is already set. msm_dp_bridge_detect() sets plugged when it
finds a DPRX, and drm_bridge_connector_detect_ctx() calls .hpd_notify()
right after .detect(). With a sink that is already connected at boot,
the first .detect() from the fbdev client runs before the first plug
event, so the plug handler then skips msm_dp_display_process_hpd_high():
neither the link capabilities nor the EDID are read, and the connector
has no modes until the sink is replugged.

plugged belongs to the HPD plug and unplug handlers, which set it while
holding a runtime PM reference and clear it when dropping that
reference. Make .detect() a pure query: leave plugged alone and drop the
runtime PM reference it takes on every exit. The plug handler, which
runs right after it from .hpd_notify() or from the HPD event, takes its
own reference.

This also fixes two runtime PM reference leaks present since commit
3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged"): every
.detect() while plugged took a reference that was never dropped, and a
failed DPCD read while plugged cleared plugged, so the unplug handler
returned early and leaked the plug handler's reference.

Fixes: c354a5ff0cef ("drm/msm/dp: don't take extra references on multiple plug events")
Fixes: 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged")
Cc: stable@vger.kernel.org # v7.2+
---
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 20 +++++---------------
 1 file changed, 5 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 3493cffb989a..19be4733fc5c 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -994,26 +994,22 @@ enum drm_connector_status msm_dp_bridge_detect(struct drm_bridge *bridge,
 	DRM_DEBUG_DP("aux link status: %x\n", ret);
 	if (!priv->plugged && !ret) {
 		DRM_DEBUG_DP("aux not connected\n");
-		priv->plugged = false;
 		goto end;
 	}
 
 	ret = drm_dp_read_dpcd_caps(priv->aux, dpcd);
 	if (ret) {
 		DRM_DEBUG_DP("failed to read caps\n");
-		priv->plugged = false;
 		goto end;
 	}
 
 	ret = drm_dp_read_desc(priv->aux, &desc, drm_dp_is_branch(dpcd));
 	if (ret) {
 		DRM_DEBUG_DP("failed to read desc\n");
-		priv->plugged = false;
 		goto end;
 	}
 
 	status = connector_status_connected;
-	priv->plugged = true;
 
 	if (drm_dp_read_sink_count_cap(connector, dpcd, &desc)) {
 		int sink_count = drm_dp_read_sink_count(priv->aux);
@@ -1025,19 +1021,13 @@ enum drm_connector_status msm_dp_bridge_detect(struct drm_bridge *bridge,
 	}
 
 end:
-	/*
-	 * If we detected the DPRX, leave the controller on so that it doesn't
-	 * lose the state.
-	 */
-	if (!priv->plugged) {
-		if (phy_deinit) {
-			msm_dp_aux_enable_xfers(priv->aux, false);
-			msm_dp_display_host_phy_exit(priv);
-		}
-
-		pm_runtime_put_sync(&dp->pdev->dev);
+	if (phy_deinit) {
+		msm_dp_aux_enable_xfers(priv->aux, false);
+		msm_dp_display_host_phy_exit(priv);
 	}
 
+	pm_runtime_put_sync(&dp->pdev->dev);
+
 	return status;
 }
 

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261210-msm-dp-prebootfix-febe95942b02

Best regards,
-- 
Yongxing Mou <yongxing.mou@oss.qualcomm.com>

