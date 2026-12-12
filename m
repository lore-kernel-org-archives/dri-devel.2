Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9EBE606A325
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B2E+xlCG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J8x5k2Vp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5626010F120;
	Sat, 12 Dec 2026 23:17:41 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE50C10F105
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:28 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIaUQS2188437
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 rnbIe2UgmG0A0TQ/FXn1th8eKBrSMg0GKaizydBITTw=; b=B2E+xlCGjDYBowx5
 SNJbPPw0t9w2ENJ2zwYhgqPuUd9yAhPAxvJxHFtW/3p6fM29BoWZLHIujAEy7aAr
 Ldoa1PC/2R8EQY07xmgMCIyPqhCdnH7C0LwEnVB8OL4gqncK6Zv68F8BHoG4czFp
 5ANuqpTR28Qf2QSehpXBWapL8KFu8hODUQIbAOFMGlda/gNdDLf4F8JNIaHM+1IC
 LXpIja1l8vZAfSZLZwLCzMFqbRXGZhKi7LbJyn3RfAP/4JMFQe2oBBZpIhOHzo61
 a5Gw23G/cRNJ/tucYR1rpmst43r1crUbztYYahW2pkDSWdCz1719GrmHMs7sNVL1
 JSHQng==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq1m9j-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:28 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55db3f05536so59920791cf.3
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117447; x=1797722247;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rnbIe2UgmG0A0TQ/FXn1th8eKBrSMg0GKaizydBITTw=;
 b=J8x5k2VpxAafJLxgi7r+6Mrf6tJVoQrDSvWeb0m91RqbeWA8DPd5oEVXPSl2fgjqba
 rJddFTTlZ9ap+ozjzmZYVw/R7NYTdXblie2gvJtngNc1uFxdIxqeHwuqETWnG4M1J4se
 p9XlVARRU/i7Oi1bTYyoBxwuzKxgohKKgOx47zFV0TsB0CtMuXOa3EMDkCro6BVrnAri
 HwNQPkT6x5WkyKqf00O1zq1BZ/2NKlxDHzpSR+D4LW4jtel2ek5trme9yhPF1bfhbNgU
 pgcGWKYN0i1x8SLhQ4Mp/Uudi7yeNHQwkK1u0VowlDkbjULbBgBPex376Bsz+6mYtUrL
 F9sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117447; x=1797722247;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rnbIe2UgmG0A0TQ/FXn1th8eKBrSMg0GKaizydBITTw=;
 b=URz0AoxHHe8MAR2zNTjx6G+56NRt5ivKLEtQOL95KRDeI9ojbyf3frHsefwz3IOP6B
 VWT3iEjda0YlP8IVrfuY/58s4zettEfojVuzcWlWNgiZSeCMj4eeXeLglxbCYrnsCU0h
 3LVYsmc1UAwNmC70/xbV+u2b8rvWgK1Y6NJf73ypaQKqXfp9vUXEkT/Y74rG6zbEPiIc
 3F2S4EaDr5lKJnE4ePhpHVJz2sCTRc6O3gF/Ep2AgONZHWMhE9Shjx7QF6nbdVJO4Fwx
 1i2TCJxPVmgnR2FKQ7Zz+sN6BAi8ARWY3MkAnlrjxUBMaQJYQ6kaU8DGHkjZifDYvDKB
 JWXw==
X-Forwarded-Encrypted: i=1;
 AL+hErHJSgfQWy1buPz7ubysYaxE3qP9hyvCJOQqDKVCEGQkGGOyCu96IiN+0fuG512UkNjvqBWOO7a8ZCw=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/2mlaVpM285TMCjgKOGxL837jDnLDn2KpWan3JSVm5ig6kWZzY
 WYJDOLoLmf18zPTaHxXZ0318gXTJp2pCCpdgM7qMPrlxkF2vg0AVc7VxsLAxrQOuWnbxxLyYtqT
 1oGT1ThQeKcbwcTDql3+Wihlb9zd02MJKNYK9QO4CB0DADdwaiekkynip0wcUkNK1FaPMtYY=
X-Gm-Gg: AZFdTZfvXmiH+99ZWv4pbs5wu/Kiu62EQaFTp9YTiTxEwgzHVHhkKG/mjdxyFMY3dq/
 wOmVUP6MfpscqYu2FyOczG/09cEL6EYkfpr0pAfbt63syPSOosb5SR6+rzXegCzYdHIKCdkGTJU
 +RCM4FQ2Bh/FfnuTHsngY1zbUEpPgKHwbcD37kaDKu8m9IxihIpCe0nDM/0I9I/Pe0QjJ/t2sU7
 /zR89yO2NHsGrXns7+YfE9LAOeJPQfAdW3AgePcPn17JPZQpizga1AqTMcOgk4+DNQV4gzHysvZ
 2Jz7xHw30ytp2MoHPk6n7LOanQ4d0M9tguEaa77V4e4T1WWSrdWnBYXqG9M4FwqKmDahcg/Sybq
 Ss/fgi8yPstaYzrPeYzhY3AKD4OP3GAII2O0bPc5P4QbMjPNVF1nOeME1XZOkgCNes5WoSWv6LC
 bBgWjFuekVW/HVcRMsfkHyDTSOS2wNwjlE/fQDe2VI3fNSHC3GtSSSTe+ZzNQaVg==
X-Received: by 2002:a05:622a:1b8f:b0:53e:35dc:9bd2 with SMTP id
 d75a77b69052e-55ea9dcf7e2mr40585711cf.66.1797117447167; 
 Sat, 12 Dec 2026 15:17:27 -0800 (PST)
X-Received: by 2002:a05:622a:1b8f:b0:53e:35dc:9bd2 with SMTP id
 d75a77b69052e-55ea9dcf7e2mr40585511cf.66.1797117446793; 
 Sat, 12 Dec 2026 15:17:26 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:17:25 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?q?Alexandru=20Andrie=C8=99?= <alex.andries.aa@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v2] drm/msm/dpu: use single DSC encoder when slice_count
 is 1
Date: Sun, 13 Dec 2026 01:17:22 +0200
Message-ID: <179711279309.3092400.8670313540433963848.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130-upstream-drm-msm-dpu-dsc-single-slice-v1-v2-1-0df82a030ab8@gmail.com>
References: <20261130-upstream-drm-msm-dpu-dsc-single-slice-v1-v2-1-0df82a030ab8@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX0cWLuG3H1IAj
 9h1sNI4CaXvr7QCfkvcpQGJbZYtaJpV5IiX8AjCGP52VYTsOMjiBKmCslZF2/7xMD7GRV9JhPw4
 EtP3b2ejCecvP4QIgh3ZaHl5IeFiFbMMecrTUb5gkPnQsuw8inGZB/fVMxIxX/i6ZlOPWSdZDkp
 8Lz6Hd1+bYZ0QqczYKNUb1/TtmWNh3g3bwaYcfcWjmzByQUokaBLUkEIcWwAVp4jL4BrXucmZwS
 94+528wFxLvKOcgRNOPjmbfJg7AB1Vp7T9K5ryxXBv9nj9EroP6lUPnO/WVqQmVU8VwQ6gk/M23
 6lDGnqvlSdlgUWgYg4ZuixFWuzy6ReMzQheo9KxokZnY6PPR8TQuyI1BZXQauVxvm9yQllJs/Gp
 60v7LNYM3wCl//ZvLZEpCstxhz9RN2RdDmmgRJS8pjcc3WvxyR9gOTSWhu6WoVn07W7TS4j/NEq
 vuX6BLdV5wSoHxXxa9Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX/9PT/ICYA5CN
 w9zNBnU2QY249BVL4oYy4+vF6JzrsFlUwiEICvXMW9Wj3k4n/Xt2rnF2I89fgICbNRFqOmckUP5
 wIo+b/RR6mEtkaTcVLVRAmKKNeIs/jc=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1dd608 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=e5mUnYsNAAAA:8
 a=4NFimAn6xQd1D8YDhw0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: ZawcT0twuePO4mUeCljJQAzsZYhRD5to
X-Proofpoint-GUID: ZawcT0twuePO4mUeCljJQAzsZYhRD5to
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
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

On Mon, 30 Nov 2026 20:30:28 +0100, Alexandru Andrieș wrote:
> dpu_encoder_update_topology() currently selects 2 DSC encoders whenever
> catalog->dsc_count >= 2, even when the panel only uses a single DSC
> slice (dsc->slice_count == 1).
> 
> A single slice cannot be split across two DSC encoders: merge mode
> halves the per-encoder input width below slice_width and, on DPU 7.0+,
> computes num_active_slice_per_enc = dsc->slice_count / 2 = 0 in
> dpu_hw_dsc_config_1_2(), dividing by zero in
> _dsc_calc_output_buf_max_addr().
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dpu: use single DSC encoder when slice_count is 1
      https://gitlab.freedesktop.org/lumag/msm/-/commit/00a92c1086d0

Best regards,
-- 
With best wishes
Dmitry


