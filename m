Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B8C606A325
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QPLScewj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z6O3UDKE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF12810F136;
	Sat, 12 Dec 2026 23:18:42 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C33F10F130
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:10 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIb9m54141843
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 +0q207Akv5VZKUKZYfanZXOQJtFafKZTp5RzLiRIyw8=; b=QPLScewjt2odRdRl
 sUABCwauszpFT/NobldlbJh9EcjWkPcQR5g6JidiOCJykXf+0ryD9TUOD+10kRhT
 XtIKllhwvoPx33rtxO8064UzDD2VuSwWQTZuJ8MoIRqORAhSi+FzKyNvKFKoGMWq
 DD8lYWvc1LiLOyDhyWyp2BvusT+R4felNO+YK34SXfWEOw9YTgsK65qMf/Mkbdp1
 IAH87qcvjJalqWY2lx27vo9ggpr46laOdv9XrSCjgrI7+MfPZAkU23bHnb9LHCOo
 XimdC+J6psBw+DHpURdeDGi0UgPdIrvb7VLzY17Njn8U2lyn3MlgrCtqH5IHms4V
 jgqwhg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj31kyy-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:10 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55d2c49c3d9so32066761cf.3
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:18:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117489; x=1797722289;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+0q207Akv5VZKUKZYfanZXOQJtFafKZTp5RzLiRIyw8=;
 b=Z6O3UDKE+ix+A9OTrThtWoM5Yju42+O9NogH1mut1HAg/wBuj6A1sTJL8g3+4ronHH
 Y1ZTwwklwznVUr0lRm82l9hd0xxlZTd92k6WY6cD9KoMLRzvERjZh1s9KTRolV/ML7jp
 JuToUt9ztyRGpKwUp0nlGJk2oAC7cidElvsV6FF7Xaygd9N1JsbpiHEawKkyXx08EJB/
 5HIkx+uxLC3WFuXfBk3L6aCO1/UO5tZZiQB7dL/N/lDr2s2XD+gI2DY3kIYaLsRSsRMv
 Jb0P6MVO054E7ZqHNH7bDg2pWuZwOL7nWfM19trfkVmfoQDP2pmmEj1CmM9jMwplAWkB
 UQ/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117489; x=1797722289;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+0q207Akv5VZKUKZYfanZXOQJtFafKZTp5RzLiRIyw8=;
 b=jPA7IJY0+FWY3QzLnO2Aj9BjaioYa17YQQtIBJXg1Pf62dhTnxP4Gm/Zg9yWs4JxAy
 cyOLTEjTKx76BmvacjBkmiZHk1xaGv/8+YiI5BghU4w8IxXGVxjuwPsiFC9BlIAATCX3
 smGQ1EGH/TDzlTMXi87e5Vk+Hm7Z5YFRnjlciYnVOpEKSnb/5LX4Y7+dWo1DtncGsKFn
 hr6cxy9tU5k331614XLb+2UyBSiSSN8tkaGsOxix3xjDzHuI0+I1goZBkmINEKVxEoZ3
 QmY//r2rwIrcUOUB1nSf7DyHo7J4B4HDgV6WSzQXABl7vERCVDPDo/zdP461/rXofeJA
 UbXw==
X-Forwarded-Encrypted: i=1;
 AL+hErFX9SnLngJKAQhyV82ia/PHGiQBj457BnGA5ARS05luupBEWL8DsqEQ9KFzf1LALf0gDGDfilhQywU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/XCE3vLmwlP247AFLPeea4P+cVQ5KTVMc4tJSifs7NsG+adqW0
 lABMunVzrFC1RyTWXHSbvAg3uLJWqCZ/8ccd1yJer/KFjMIJhu91/65cVKFFyg31qM3w2dMCX2a
 SZ7Pu+tk//MmVDM9bo0/SXT2XyPhwMXIRsxrRXqMWKiswtMOp7i7Tq3kyK/mgXPysw2E5KFE=
X-Gm-Gg: AZFdTZfaIAZ2vzo5Gas+s/evpYGzfUQTUL0s3oXegwTiu7lRUqBArKvJnnzJdDWpubm
 XrMG4g0DPw0WhZWuS7VupD9wxSJViucLD46draOESPKOwAseaZ+U6M0FbtdahV7bVLSf0rPI62C
 XH0ezbc8Q3kTM/w776fZLixlgwCOZOv1aqpn+zbsWvxyL5ZjKdOT2dvPB+G+qXxBr1JWR0py3wa
 kMDdQTG9jGAl75slPbZfiEv2kOH/AQW+456Vs/dPGzrPYrC7kdhmBR3lMAvGAFReRErIez8+4Yd
 G0KslzwU3CJVYJlcARGBz1RoKwl9jPah9wraam8i9zvLSQUqr1AmCmp0CcWVhjAjTcboKpAq2XF
 aqpta4c2LzwSDhens92sMl8ORDEDBU+Ve841afpEbq0beDa1QT5N8uPYJ+0Pou9/8k/3xWpG3bg
 gkTDTHU3raiWwWt7tl1MrztgbRxnMd0pl8UodrjuvGGPZV+Ok9GZMLjr1aLpBWRw==
X-Received: by 2002:a05:622a:1a92:b0:55c:5ebd:8824 with SMTP id
 d75a77b69052e-55eab5e141dmr37266851cf.71.1797117489151; 
 Sat, 12 Dec 2026 15:18:09 -0800 (PST)
X-Received: by 2002:a05:622a:1a92:b0:55c:5ebd:8824 with SMTP id
 d75a77b69052e-55eab5e141dmr37266351cf.71.1797117488711; 
 Sat, 12 Dec 2026 15:18:08 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:18:06 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Michael Burch <me@michaelburch.net>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jun Nie <jun.nie@linaro.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] drm/msm/dpu: count the pending frame before kicking it
 off
Date: Sun, 13 Dec 2026 01:17:37 +0200
Message-ID: <179711279326.3092400.11752584656679931505.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261013172703.12273-1-me@michaelburch.net>
References: <20261013172703.12273-1-me@michaelburch.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: jVcK5cuFYr2eQw81qwF2M32bMVpHO2eH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX1A7I46c2haVv
 UKksd0YZd7NTBn3CY252+dDpMlgfG6Q4bAIUfO31AuhYQ/hij+BoctMmrX+0PpsHCpBO+iUDcmu
 6LvMhzP+SL/GkLjQzZ7q5OqHApxKgW4OiY4Wyl991e+cCMUsy0OwzYGwYQWevlgMq0weBidcbaY
 nPEXZvMViSAJnel9zNNzblUdUKW3GVS7q6M6l+DXxMPVA34mrQGYJwB+tQRa0/RIDjS3JcjPtzG
 IEhQd3gor8g37+iIVbN9tzmPh4ksj+4hga7LDCbEMWE4uU0f+bVs6KSZt364kHGYRQ5jV1k2mGb
 ezZ62Ar+AY/ZNFSM9qfEqBId/2yEopo5q62dialNPLXrVLQmGlNXq5L1fQqhUXguyoeIQeTgaNL
 4bp0REjQKu/8nbEOXioFaFi5ZuHItGD3ifWpTdckmtZ9hP3vnssCftiGaYJJADQtfu3+b6jj/UM
 PZz9JGP0ByQUUQ3fKVA==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1dd632 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=e5mUnYsNAAAA:8
 a=A7Sr8COCatPcUnOWD_YA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX5PR8cztwZm3R
 XMBvC67Hwc8u2K1AZTHRtE9FsAhZyrDL8cwUzQJNlMIGt+wstCTJmdgoBdcftV4yKdrxiXuj307
 q4ToSbWlfSPzfTupvahg+oj5ceb1Dm8=
X-Proofpoint-ORIG-GUID: jVcK5cuFYr2eQw81qwF2M32bMVpHO2eH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120092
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 13 Oct 2026 12:27:00 -0500, Michael Burch wrote:
> dpu_crtc_commit_kickoff() increments frame_pending only after
> dpu_encoder_kickoff() has sent the frame to the hardware. If the frame
> completes before the increment, dpu_crtc_frame_event_work() sees
> frame_pending == 0 and ignores the frame-done event. The increment that
> follows is never matched, so the count stays one too high until
> dpu_crtc_disable() resets it.
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dpu: count the pending frame before kicking it off
      https://gitlab.freedesktop.org/lumag/msm/-/commit/656e6073024e

Best regards,
-- 
With best wishes
Dmitry


