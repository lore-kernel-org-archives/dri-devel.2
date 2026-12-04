Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E0D9606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 23:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LAthJqLg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c6fIlGRt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 08D0010ED0E;
	Fri,  4 Dec 2026 23:11:21 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F0BA210ED19
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 23:11:09 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4Lch4j2166414
 for <dri-devel@lists.freedesktop.org>; Fri, 4 Dec 2026 23:11:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=jdbEoCsF+m+esrhe6BsbCx
 I96otsdug/dfbV7MvhO0U=; b=LAthJqLgDVWASCXDQtKO1Kt/BB90uHMqP0idQA
 lVCRM6n+uy5ke2YJEW2Iz+Ppw4oP9jEJ+wkLfsTlyYns8M/BfzEuV+cKOLw2N6DT
 R/6jNJ6AH1s2YishswAGdyTgsCLj6XuR20OSRD0mLWX8dDLisv+F59xgu/HjCENM
 s3APdAZzMmGf6htFzYR2t+rHhatEPRYb1VM8B73/7gxzpwqZKsEEe7cgAvDUBPek
 qxVd7JuaOHj5VcCrSRtqnnFjY3F32Yy+WxaAMx30buPYIxNENIkF3s4YemE2246u
 EOaT0KdJUXhCB6xoUkHLe5qLoYYFJsFmloTkRJNE3coplbPw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jc3turjau-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 23:11:08 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-946038e22f5so306637485a.0
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 15:11:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796425868; x=1797030668;
 darn=lists.freedesktop.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=jdbEoCsF+m+esrhe6BsbCxI96otsdug/dfbV7MvhO0U=;
 b=c6fIlGRtZ+XHilcBvnFGs99h7+mqoJs7lCNOLyEOhCk91V77m8Yv4lY3vnWEn8V8ut
 I5dLE9Lod4+hbDTmt2q8IPeycs0UnZFBtOVlbVSxxT2ohSTpj3uMayz5pQhEyMkRjYY6
 pgaXAp9AS0/RrKsRTCSTyH1YbBsyA5pTsrOjtGu43SeXmu05IW+N3gqgG2dSNw6qXQkQ
 xmiqUzdoGFnQBTwyQnsGMnltWkO7adATnwvSl9Ehtf54wDLDpHnJi7ndYRDNjp/U2iFK
 0wS5rTyWBMss3ngRVfOqK9FhD0gWGHYvpIre5LxR5FxyFHv9q4fNQYKsiAQDSOLpuAUz
 q+GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796425868; x=1797030668;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=jdbEoCsF+m+esrhe6BsbCxI96otsdug/dfbV7MvhO0U=;
 b=DnkymXh3Eea6dVj8ATqc7mQXN5Xd9vosVVow4gfSQlV+ku7iTrZMzQ8DZtYNv4K9ob
 zk7WX3+qNd2m3lBOy9Vtbqr3h3wZ9ZluCD4/+/VotmZ8ZsfnERC0mgH0SHnQzdAE/26e
 y8yf7/E0LtAN5ENkIus5joOSjFSgLb0WMwkmaNrMQ7GSMFqVMQ2glGV84NVOxgy4ersa
 SoLLS3L4Rpbd+4+qXAS5WyV4MQ0qoeRUeIID3ogapsMdU29FmoSS82xrFsi8UiBDOdzw
 4i04aoIjYw8VOqR+BWSejbqTKdh75H4ceS2Z4Bq7Pp9tggW69gjz2GqTQnaQQD/d/5Be
 yPcw==
X-Forwarded-Encrypted: i=1;
 AL+hErG+7qMNqJvWc7RFAfLWeyFfo8Vz/8JBRi2jM7nrfjzLe8Ye+ktyzZlQOxwzt3dCyt4di5UBQn/u3kc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8KSfshJwISzC3P97kSNH6cXF2uD7X/ECGkw+JdXTJQoFnKimar
 rfGMBrD+69Aq3/HSpUre1kimcC2eJ+jvApTvRSG11CMWWVxsh3gcp0K+6zYo31HOjX4Vi0/3rYI
 LbwRHpP1ZYSQX4nseii9xLh8YGFCLpEOaQyNnHQ2H1d+HoJ+rvl8ODnct1La4ptQj1OoS52I=
X-Gm-Gg: AZFdTZc0HHMd1+4emtqr/isBTXggfGt7i8tEEykwHG+GmcUF6SWYsHU5GwAZTW/6q0T
 1KnlalE9+UjnlThdEkGaPNobsPC2kdawIHQkVr2e9flUsxNU5ZSYH3idOvDilW2zHj933ociq3/
 dVHDaT0LZ5zN6+fS4JVmdoB6x7aDTmxXHPUVwiZIcZdHe1ozH2KU+ZuVRWRO8Xj0lGIa+lR09ZA
 NlryFdkT2GfUn+7ae8uUJxb4ZNUQ92PYaSVh8jSsscvdnOKnqeVQK/qhtL3n5lq/NO8NUZt/004
 a7+0QEzkCozkS0T8D4VMW71U2F0gVISMIZrxUAbhS3q7/DzuhOc7eFijC+4Rat0MdE8iM1Znvuy
 EI8PtYMTv/MKJp+rMuH04MhxetMmyf1lsB0mQxahPYtfVNdnQtHvBVn5jkQHf0eY3Eh5OKycKjR
 F2fkEnMW6IQsNHdJDZci1aSYaPtbOrfSBxJY/u1w+uVRE+0NZfmMDBG+SG65vI5aEWo1DBjwhtP
 vs=
X-Received: by 2002:a05:620a:458d:b0:944:2e2e:69cc with SMTP id
 af79cd13be357-94a82dd3acamr602677085a.49.1796425867835; 
 Fri, 04 Dec 2026 15:11:07 -0800 (PST)
X-Received: by 2002:a05:620a:458d:b0:944:2e2e:69cc with SMTP id
 af79cd13be357-94a82dd3acamr602671385a.49.1796425867325; 
 Fri, 04 Dec 2026 15:11:07 -0800 (PST)
Received: from localhost (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr.
 [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea2ac2afsm89985585e9.12.2026.12.04.15.11.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 15:11:06 -0800 (PST)
From: =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>
Date: Sat, 05 Dec 2026 00:11:03 +0100
Subject: [PATCH] drm/msm/dp: read eDP sink caps from .atomic_pre_enable()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261205-msm-dp-edp-hpd-pre-enable-v1-1-deb11e490e62@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ6CMBBFr0Jm7SS0UqJexbCg7QBjpDYdMCaEu
 zvK4i9eft7bQKgwCdyqDQq9WfiVFMypgjD1aSTkqAy2tq2xdYOzzBgzkm7KEXMhpNT7J+HZ+cG
 466UJrgX19Rr482/fu4Nl9Q8Kyy8I+/4F1gAaVH0AAAA=
X-Change-ID: 20261204-msm-dp-edp-hpd-pre-enable-35bf15984c56
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org,
 =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6179;
 i=loic.minier@oss.qualcomm.com; h=from:subject:message-id;
 bh=MdD7/J3RBaWvDzMLb7WwICtV3LFLIvgedrJrP5GfJFM=;
 b=owEBbQKS/ZANAwAKAfEUCEwIYRERAcsmYgBrE0iJbFgZnMd2JNx7bBwnOTbLfl7Gc8yv9+WPW
 2AwVWfn9WyJAjMEAAEKAB0WIQTqch7pmdMTXwhg5UXxFAhMCGEREQUCaxNIiQAKCRDxFAhMCGER
 ESHLD/9VxPV9O5f0wE8tplmM2pQBfAXGxLPbbjm1HDMXaQkT2SkEzNQMI/tEKLEZw+BnbPQnieI
 AxySEgmceSSub1eLDWU7BHWOiR+qMRCYBY6D6dcMG/KRFcTZJAdXSdEErr5BEan017A+HDVQE6i
 iQ+REP4je4HuvC6JIfFJ19rayTLztGQzigTvHhxRfWigyBx2g2xluVjGeP891xcT100y7m8VPfU
 lnm4/gw48IFDJ/Kg9GreocdojvUrvq8TWuAoSSoOAPngbXdOvlej36kWYtchaXWEHqiH9YqBUMN
 yojzuRycCQMdlu97PqtnNEtempbHE5Uuyobfsw2zmSppCXfcz32GO2iTzC2zQnDm9JUDbG7H6M2
 iOaWdDyaQN9yKmwzXDmv2cDbKUIhBpw8Y4ilWuPjphIYk67bpcoGLVrtO5GIqrZFCfTyj5vXVSM
 URAgTdYSHGDIzos2uztQTb4BNxCnWS3ws0orQ2Tu8V9YVbgP94EMRJj4faclq6wEoHgWjp3RrWc
 NO9/Hsj+a2AqMPXv+pFOh15IUrWA5yoX8eqJny1RnrylmA4Mr1DP2uqaAL3i9oe+MrAQ+fjt6oe
 WWMR1jdD/rXttJm6DE//x9TqGGhtTGKMCOfGG+YfQJ77ZVdQ0NBVhDod4PwbvQ8hxaM6zg27OE8
 O8YCcsIwCeeLyQA==
X-Developer-Key: i=loic.minier@oss.qualcomm.com; a=openpgp;
 fpr=EA721EE999D3135F0860E545F114084C08611111
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA5MiBTYWx0ZWRfX+olGlDFqkQqv
 k09OyawiZgJSR4zHbVMH1mnTCITnZx2lV+kPAhCsMxTB4m6SC+KtJCpCQ7PagHekiKBJn0+F61V
 MIX0+fJDJ9eVeelKF04Wy4YB1fDp+bc=
X-Authority-Analysis: v=2.4 cv=Do3Da2/+ c=1 sm=1 tr=0 ts=6b13488c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=1DJE4BK-_4Y_DFwIpUcA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA5MiBTYWx0ZWRfXzvy+YJLUoK57
 3r2no6lAOaJ/Je2cjfE3PH+U4fJ/QW8MBCbZAc3qbfmbgRJNW5uASUV3FQkAXmqdLTnMfKHELvy
 7p7WOGF23S8FXN2Xdhuu29nd2O1cgijYF97PDjY278jwUMYFyoR2Do+Ewq1yrS8HS8tNHKIEx1m
 VUf71KynNhJ+jt71WMqgwHKbA8QjEjVCAxjtVIDLwdZZxuYrQToXXqgV7+PAJWtXZ2cqk7DXUuQ
 pQwrOXRY9isQvsZXTN09bekHJFwKCMSMxGc+q5LZ8BOWMkHqksHW3OsSljI8WVXqzgx0b+1u+7b
 hv809mokuEpcBgRnEMKCS2veGfuPpPy3ncCnYie4VJymuqh2wYgurrpLkV4cziC8Eu9a8iNWTGI
 l6WQt7KsT3PWU7xQAeQNFurMtBGdsqNsmAUYYnV9A5JCUG6fYO1bUkeaTE6fzKa8ZmVGP6PAbKU
 LCb55+TShZ49CY0gOTg==
X-Proofpoint-ORIG-GUID: gg-cbq01hgm9BlTnEvLmj9NbrgPKYIpZ
X-Proofpoint-GUID: gg-cbq01hgm9BlTnEvLmj9NbrgPKYIpZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 clxscore=1011 lowpriorityscore=0
 suspectscore=0 bulkscore=0 priorityscore=1501 phishscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612040092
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

eDP has no HPD-driven plug event, so msm_dp_hpd_plug_handle() -- which
reads the sink's DPCD and fills in panel->link_info -- is called from
the bridge enable path instead. Since commit cd07d6358840 ("drm/msm/dp:
drop deprecated .mode_set() and use .atomic_pre_enable") the mode is
programmed from .atomic_pre_enable(), but the eDP plug handling was left
in .atomic_enable(), which runs afterwards.

On the first enable of an eDP panel, link_info is therefore still zeroed
when msm_dp_panel_get_supported_bpp() derives the maximum bpp the link
can carry from it. No bpp fits in a zero link rate, so it falls back to
the minimum of 18bpp, and the panel is driven at 6bpc, with visible
banding and washed-out colours. It stays that way until a later
disable/enable cycle, such as a suspend/resume, reprograms the mode with
link_info populated.

Move the eDP plug handling to .atomic_pre_enable(), ahead of programming
the mode. The downstream panel bridge's .atomic_pre_enable() has already
powered up the panel at that point, so the DPCD can be read. The
matching unplug handling already lives in .atomic_post_disable().

When exiting PSR, the eDP .atomic_enable() skips the full enable
sequence, as .atomic_post_disable() skipped the full disable sequence
(including the unplug handling) when entering it. Add an eDP
.atomic_pre_enable() that skips it as well, to keep the plug and unplug
calls balanced; this also avoids reprogramming the mode, which can't
have changed.

External DP is unaffected: msm_dp_hpd_plug_handle() runs from the HPD
path there, well before the first modeset.

Tested on hamoa (Lenovo ThinkPad T14s Gen 6) and glymur (Qualcomm Glymur
CRD), which on first boot see their eDP bpp go from 18 to 24 and 30
respectively.

Fixes: cd07d6358840 ("drm/msm/dp: drop deprecated .mode_set() and use .atomic_pre_enable")
Suggested-by: Dmitry Baryshkov <lumag@kernel.org>
Signed-off-by: Loïc Minier <loic.minier@oss.qualcomm.com>
---
The ASUS Zenbook A14 (glymur, eDP on 2 lanes @ 5.4 Gbps) also shows
18bpp on first boot with a downstream kernel, but doesn't light up its
panel on mainline at all, with or without this patch: eDP link training
fails. With the Glymur eDP PHY series [1] applied on top, this patch
takes it from 18 to 30bpp on first boot as well.

The PSR exit path is untested: psr_enabled is off by default, and none
of the test machines enabled it. The new check in
msm_edp_bridge_atomic_pre_enable() mirrors the existing one in
msm_edp_bridge_atomic_enable().

This patch was developed with the help of an AI coding assistant, which
drafted the code change and an initial changelog from Dmitry's
suggestion. I reviewed and edited both, and tested the result on the
machines listed above.

[1] https://lore.kernel.org/r/20260622-glymur-edp-phy-v1-1-814b45089ac9@oss.qualcomm.com
---
 drivers/gpu/drm/msm/dp/dp_display.c | 13 ++++++++++---
 drivers/gpu/drm/msm/dp/dp_drm.c     | 24 +++++++++++++++++++++++-
 2 files changed, 33 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index c0c150e2c575..8e663eb020cb 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -637,9 +637,6 @@ static int msm_dp_display_prepare_link(struct msm_dp_display_private *dp)
 
 	drm_dbg_dp(dp->drm_dev, "sink_count=%d\n", dp->link->sink_count);
 
-	if (msm_dp_display->is_edp)
-		msm_dp_hpd_plug_handle(dp);
-
 	rc = pm_runtime_resume_and_get(&msm_dp_display->pdev->dev);
 	if (rc) {
 		DRM_ERROR("failed to pm_runtime_resume\n");
@@ -1461,6 +1458,16 @@ void msm_dp_display_atomic_pre_enable(struct msm_dp *msm_dp_display,
 
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
+	/*
+	 * eDP has no HPD-driven plug event; the sink is brought up here
+	 * instead. The downstream panel bridge has powered the panel by now,
+	 * and this must happen before the mode is programmed below, as that
+	 * depends on the sink's link capabilities (e.g. to pick a bpp that the
+	 * link can carry).
+	 */
+	if (msm_dp_display->is_edp)
+		msm_dp_hpd_plug_handle(dp);
+
 	crtc = drm_atomic_get_new_crtc_for_encoder(state, msm_dp_display->bridge->encoder);
 	if (!crtc)
 		return;
diff --git a/drivers/gpu/drm/msm/dp/dp_drm.c b/drivers/gpu/drm/msm/dp/dp_drm.c
index c1e4147bfef1..a26943adf37a 100644
--- a/drivers/gpu/drm/msm/dp/dp_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_drm.c
@@ -136,6 +136,28 @@ static int msm_edp_bridge_atomic_check(struct drm_bridge *drm_bridge,
 	return 0;
 }
 
+static void msm_edp_bridge_atomic_pre_enable(struct drm_bridge *drm_bridge,
+					     struct drm_atomic_commit *state)
+{
+	struct drm_crtc *crtc;
+	struct drm_crtc_state *old_crtc_state;
+
+	/*
+	 * When exiting PSR, msm_edp_bridge_atomic_enable() skips the full
+	 * enable sequence, just like msm_edp_bridge_atomic_post_disable()
+	 * skipped the full disable sequence when entering it. The link is
+	 * still up and the mode is unchanged, so skip the pre-enable step too.
+	 */
+	crtc = drm_atomic_get_new_crtc_for_encoder(state, drm_bridge->encoder);
+	if (crtc) {
+		old_crtc_state = drm_atomic_get_old_crtc_state(state, crtc);
+		if (old_crtc_state && old_crtc_state->self_refresh_active)
+			return;
+	}
+
+	msm_dp_bridge_atomic_pre_enable(drm_bridge, state);
+}
+
 static void msm_edp_bridge_atomic_enable(struct drm_bridge *drm_bridge,
 					 struct drm_atomic_commit *state)
 {
@@ -276,7 +298,7 @@ static void msm_edp_bridge_debugfs_init(struct drm_bridge *bridge, struct dentry
 }
 
 static const struct drm_bridge_funcs msm_edp_bridge_ops = {
-	.atomic_pre_enable = msm_dp_bridge_atomic_pre_enable,
+	.atomic_pre_enable = msm_edp_bridge_atomic_pre_enable,
 	.atomic_enable = msm_edp_bridge_atomic_enable,
 	.atomic_disable = msm_edp_bridge_atomic_disable,
 	.atomic_post_disable = msm_edp_bridge_atomic_post_disable,

---
base-commit: 5dff0c81e94cd72d52bdfbb6044462c1be10f8d0
change-id: 20261204-msm-dp-edp-hpd-pre-enable-35bf15984c56

Best regards,
--  
Loïc Minier <loic.minier@oss.qualcomm.com>

