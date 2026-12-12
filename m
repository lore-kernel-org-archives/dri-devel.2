Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A2F606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VZmS2C/w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HhTS1Xr/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AAF3910F15B;
	Sat, 12 Dec 2026 23:19:25 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C13210F140
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:37 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIaiHR3861483
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 1uUPRqKBeiQDUQh+CvlFlX/PO9mnqyMN7XE5556Fi+g=; b=VZmS2C/wBBsMEdo1
 LCU9N6xwn4v/EmvvIDpq32c6Ai8jFuzF8sAJLmrdB8rK03Oli6+heMcgOimCMk2Y
 qP8ofHQIfVB8l6hBkN4w/OLZoQdySAnehahAWNiLAb0OjS3c1wTBop/LsWrcmuD8
 0ignPCIexK8XRG2ZTWwuf4nHCNLKiBWrCFGNw7zhGp4tK2X1w12ff49fIBmDqmNg
 2XE/Mm5RQRttd8pOXPry8esFZGPdELZonVfyfqGZVNva8GMPm7MdCNABfWeD74D7
 qp3Zl9j2COCorteH2cbLZoXB6sUolQlk+LQhjKBvwfTJvFiMo172OKcIT//V79tv
 OKm/hw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd9kke-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:36 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-54af6c38092so27576321cf.0
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:18:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117516; x=1797722316;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1uUPRqKBeiQDUQh+CvlFlX/PO9mnqyMN7XE5556Fi+g=;
 b=HhTS1Xr/xAfF+b5M4dFNQ08ET8/fhw9m3UkT48riXX8FiVt9lm8FOHaMH4KtN6x/cp
 2lJIhxKQ21j7BLfuflmZBncrxfEojp1/T8TpyGc9X0tbxRGTUwPSVPmuq+sv7yAyqnoF
 NL58ME1z3lSkDixru4vw1hPEJmb8z2ijOB5FO0zVFrMlXMvi/+rhHvzNps3gJTWhkzdq
 iGk2oKLX2C8m+9xkAYZmzKh5tJnNGSkm2oq4Nu0tyEEPVq7x4Q6+wFe5OG61IsCkw9zn
 Yuv4dFLYmBl1A5OLk1kvllsatcbRjQPtOTyGH69v6qNeLgWmIu4sqcTfDNeei1UvxsBl
 Yi+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117516; x=1797722316;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1uUPRqKBeiQDUQh+CvlFlX/PO9mnqyMN7XE5556Fi+g=;
 b=RezDVX0FeTxi8GAwJoE4SlZM5Z3iiRzsgk8apOWg/L3vTfRl3696UeSrTbv4Ly/XNT
 HaAyMdR4BZ7gNjnqWwqDlMVeW/Rf9EIEKAPdQsSzYthsg0Ic2AFgtrCp1LGSHJkqNUfs
 A++teEBucw0J6LIH+Vz0MrPkeiobzWoibMy1hy+wZavIwZIFGhX9fkFXzvmoclFD4GRq
 cUj1TIDZDkb2//LOb8ikMWCRMy6aKzSY2fo4g+I8fnjaA1+B5kO/kr/8AZdff1hN8D/p
 Jwhw0cNVf+W/uYrFTCoEfc7dViPg4Ov/XBImSw+n51VrIE4e2si4UmUYYY5g7q7/ELkk
 OCCg==
X-Forwarded-Encrypted: i=1;
 AL+hErF8PDtjW2Bymz2zSChr3yYj2in+GrfKsa59sUebkR+xoO+COz1ZL78RE7BryjmbcpvYQhTFizi4zH8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+r0f27T3JuT5ye1/rlz4UYSO3ZhuABk5u5wHN4dTGPfztpiRiE
 97eXH8Ctkwy+H2aI/zwh1yWw5yNlF596eEgeeWZK5lYBiDLmY+SCNUf6ZNAYgGbFhviJB+Mxjgw
 hUe+S24nmbKXvHA+ClxfAwPNoGwwxWgIFmakxmcMcpG8kcEN+LIf/H3P+G0VKCgJ3OmsK6Ms=
X-Gm-Gg: AZFdTZej6LvhXOCRFiDUVILgW5EEwOlM0xSpqeDOZPrbdQjyZ46dr4oL3GUqKv67kbs
 9pjEKUDVtsS+S7c5sULBgpWqdWv0yx2iEQde6/vIiMsnPdDRbkxTWm7V8gKJ15SrLxw7Jza70G3
 nr741gKcU0RIq2WfToRJ3DCU4TCKTTanRh/yfxY0zYlAQ4mshE5xhZn3hzpvdSCbM4PPERctlSv
 daeVcxn6YsHbM2+IV8qcAAprCszephUptcRj5NxYhjit0UDQvClTzHGw0sHXV3oV8q0r1LWZbu/
 KSAezq1QF/Cqv5uDnRGKJ/dzwsu5uGBMAgEsBXkKJa4FLjx36PxO8PrT4Q+UYqj0tdpX8/w+OBT
 5M9B5Lg0RRIqlTB7SFOHPmzo0c2rNSs9qDyKF6Y4yJHj1tsqzQVQ1V4+oj00xg/UusT4rqBiunG
 R4SUkinvfvvp8fNoxOsHVsVwOJrgjwMo4WmwjoQSsFuI683sJYkKDCcUoBwpx2Xg==
X-Received: by 2002:a05:622a:164c:b0:55b:d65c:665e with SMTP id
 d75a77b69052e-55eab4d9e20mr43504621cf.5.1797117516372; 
 Sat, 12 Dec 2026 15:18:36 -0800 (PST)
X-Received: by 2002:a05:622a:164c:b0:55b:d65c:665e with SMTP id
 d75a77b69052e-55eab4d9e20mr43504381cf.5.1797117515913; 
 Sat, 12 Dec 2026 15:18:35 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:18:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Joonhoe Kim <26rote@gmail.com>, stable@vger.kernel.org,
 Abhinav Kumar <quic_abhinavk@quicinc.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v9 00/29] drm/msm/dp: Add MST support for MSM chipsets
Date: Sun, 13 Dec 2026 01:17:48 +0200
Message-ID: <179711279303.3092400.332896956024885385.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261119-msm-dp-mst-v9-0-ca61be4edfc3@oss.qualcomm.com>
References: <20261119-msm-dp-mst-v9-0-ca61be4edfc3@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX3AYL8P9orEw1
 WPD7LQIdZbXAaDaBWp2hY0qJ2r9XbuFbqSytiTL0Y+NPInx9JRXtUayOnhUKb2acD6SvubLIxGm
 hpvTw8sr19G93Rctpmm3BbRPlFiaIRsLtJ1FTXAVLf6vELMTxVnzxG1xpXUPhnciJDBwdv2Ljii
 K24fjKHm+yVYl0MvSvfr5k+0HXWpFqcuCH/Ym5CSC/MmOvQ1JfKOYOftInb2L9UnqWGlrYS/Wv+
 YERTsdwLWc1Tl1ldKhAnAdcrbM1xhGt1CTjnpn+uAHUrV2wY/mJr/e8NAqlMt02hq7ucM9gz2Im
 1qKrdhlVBtx7m/yWXXzz3YRioEUwmPmRRjEGQ0GMZf4KsPz/hapey6FmiyjAxpJ8pxrYJYx96dc
 vqa2c8CIM9O85y1v/Uudn49zn+9DDY0VnAy8/1ltHgR4G/cxGVGffsEdp2DiTJL4i+LlKakmxwV
 nzIfqLWRz7VunC9/jmQ==
X-Proofpoint-ORIG-GUID: yrzaF8mmNIZIDLJ8wt_QT1433MS-P6gQ
X-Proofpoint-GUID: yrzaF8mmNIZIDLJ8wt_QT1433MS-P6gQ
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1dd64d cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=e5mUnYsNAAAA:8
 a=NtFGmenAaefONujONKUA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX9rgW0fNGYENi
 5Hve6+o1xhYvI0KzJEB5chBpRAIEOCy+bTCqHp4x+EnurUqqkDHDtyMck1EUYFTYv563wbPCkQ8
 8V2FYDYdSv4qHbsxIIWNHUADg1wUP6Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092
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

On Thu, 19 Nov 2026 16:24:02 +0800, Yongxing Mou wrote:
> Add support for Multi-stream transport for MSM chipsets that allow
> a single instance of DP controller to send multiple streams.
> 
> This series has been validated on sa8775p ride platform using multiple
> MST dongles and also daisy chain method on both DP0 and DP1 upto 1080P.
> 
> With 4x4K monitors, due to lack of layer mixers that combination will not
> work but this can be supported as well after some rework on the DPU side.
> 
> [...]

Applied to msm-next, thanks!

[01/29] drm/msm/dp: skip sink requests while the mainlink clocks are off
        https://gitlab.freedesktop.org/lumag/msm/-/commit/316f1496d730
[02/29] drm/msm/dp: add support to send ACT packets for MST
        https://gitlab.freedesktop.org/lumag/msm/-/commit/5184a90f5e66
[03/29] drm/msm/dp: add support to enable MST in mainlink control
        https://gitlab.freedesktop.org/lumag/msm/-/commit/53836bbfe77a
[04/29] drm/msm/dp: no need to update tu calculation for mst
        https://gitlab.freedesktop.org/lumag/msm/-/commit/bcc173bf2243
[05/29] drm/msm/dp: always program MST_FIFO_CONSTANT_FILL for MST use cases
        https://gitlab.freedesktop.org/lumag/msm/-/commit/978f164fef69
[06/29] drm/msm/dp: add support for sending VCPF packets in DP controller
        https://gitlab.freedesktop.org/lumag/msm/-/commit/3040f32d9188
[07/29] drm/msm/dp: add support for MST channel slot allocation
        https://gitlab.freedesktop.org/lumag/msm/-/commit/6250e7c57ff8
[08/29] drm/msm/dp: replace power_on with active_stream_mask
        https://gitlab.freedesktop.org/lumag/msm/-/commit/5fed2bc9bdb0
[09/29] drm/msm/dp: factor out _helper variants of bridge ops accepting a panel
        https://gitlab.freedesktop.org/lumag/msm/-/commit/e2c94867ec26
[10/29] drm/msm/dp: add link_ready to manage link-level operations
        https://gitlab.freedesktop.org/lumag/msm/-/commit/15d4c3aac359

Best regards,
-- 
With best wishes
Dmitry


