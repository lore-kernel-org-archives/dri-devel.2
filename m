Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F9FA606A32C
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:17:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zo65VxQW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V/UoArLV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD6E610F0F7;
	Sat, 12 Dec 2026 23:17:36 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9BF1010E61A
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:25 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIaZBV2222309
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 V2VjAFr/gfvTyN4sNwjMn+lJkqwNQfGoSbsP9tV0Hgo=; b=Zo65VxQWPykHqFNk
 uR7CcPW3NkT93r7Mj6T4OptSPN7zfbuF2rtoeQFcSVIqwxCoLKLrcCMNrTqQ7gdU
 tiMe3dNR9iGPE4DgID4PanV9EJ0Ek3RNJrhXiVu9CpIjkUmDHtzIbVZBW52SQ3M9
 qRmDs0ku59BlBnik4sJ+rWLdEQQcml83TcYyq7ofxqMx3i/L+hI+GrG8DgOOnfm6
 TjIM3Zh3ab5Zubwl4GZDmh3jPGik08LFXYECnpmv6MTBibfsi9/zuEaugJi78+PA
 DtevvrB0pVq6qkLYSsJqnbro+H3KUAO7ajEQFXb06sOAOg2O4gZCc1+D7bmaSs29
 QpdfeQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrhmvq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:24 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55db3f05536so59920411cf.3
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117444; x=1797722244;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=V2VjAFr/gfvTyN4sNwjMn+lJkqwNQfGoSbsP9tV0Hgo=;
 b=V/UoArLV5mUdm0oBudCZkd/ACcH67UtaYcf7Iqu4VSDVkIYf1ZftrXIXmOiHInGZya
 36PHQN2jOQoxoQ972xsRO9E9ob7CzkgtlfucuGYx4ThIGWcfIdhiPnenVLZmyiZZMYdC
 ob2kuq0oOgrB83jSRJqu1KNuYKYB+xtVfDdqQZdbtc3mGE6/7B2XqTxS2yTCfSSH74VF
 FHHY4gB0/i91FUN0dSeYmzBBUUjMixv0gF6b3rJdvNlpRKxdU6aE1U9i4hG3l/t1U+X4
 Hkw0RL2aY2ip5bBcXinqUEb0NEr9b7khz+L5yvUKTJf995ALpFhqlYeOVjyGB9C1/62R
 xSEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117444; x=1797722244;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=V2VjAFr/gfvTyN4sNwjMn+lJkqwNQfGoSbsP9tV0Hgo=;
 b=Cpi1nKSy2191z2CB+uBUyPGZkDwSGjlDOaTBGkS1OBwZEGxaWTX3/Xm2kKNoPZMAn5
 wELq97qo3WLsPCSU45mAG5KIZxh+kIJ59pMr92mDzG8Ldsu4WP+eJZquB3h0YrQBeKjX
 XUolO9JpOpFU9nN64KC8nYwf0MeXY8PGs5APyvMvY11W/krGYO1kbBlPjYm3AdRQwwup
 D7S1KGZAZmkQT3FJvooNrtxWpmgZ3rGqN8oe2y4ynO19Rkh0cU/7SxY35AoqxxlIGp69
 E7S//qXQySiY9Yj5op2Biv0dPqCsAQLJSwjIBiCe3Wpqm+tOHbRDueI4DUGVTS6YETam
 7B7w==
X-Forwarded-Encrypted: i=1;
 AL+hErFUD6acqBKZMOpxcyzd8ZlfbtK94tLjufjEFUj3p9FxVC1yt9PSAMgg1dTE5M7etsTHCb9ay+6x6eA=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8e412vHx6RZ1Bnwa6Dg+A0HcpHtfHVzeJAK73n62Fg/1NUmDMO
 gSv++km0BdlbpV3Uuln038lSWvZUq364y6W11nf46e0aVcaPU+ysrXrCfbHeHakQO4hAQp4Ecz5
 v+kbZ2sVL7rjXSaz17o2zSzku5Cktdqmm8YzAX9fRBVVvBUTC+S1oqra9oFp4ehXvkFJhdQs=
X-Gm-Gg: AZFdTZd6hMxoXyFDusuLRAvyWyHRkZkl4+q4YuYITSam7DFIiPT/wXq8kfv+WUECsoV
 MLsnYn7rr3kNAUv1UQrTa/6g7vJJFjSy2Mzq4fm2c4NvFBkfCZ0tPaA3oA251mocqQNZjJO9Qum
 sQWEv4CPqDMhDXv4Z2ex7hWKLF/QVpcaVKCAWv/QtfA9YbR7tC/5E5qB0KhPLCM3JcS628VHvMj
 ZZzNiCmCjKJMM1BY4TsNo43zuFszKJZKFsJzJUfShFHObPnAU2zti587QzuaSWQsRSetMrAzrBN
 gtUOK2s3VO4ewr8yr/t3kYrhx3Vu+19q0OxskDMcGYwB2lZ9xfNKrfndy3aM40OLLwVwDveY9t2
 95z7G7TZZ/qfWE/E3+71adSoOYZJl9D8hsRLDPAiKBV33uyGkqFIO2mYIA2DeoKk6TWWDhWOY10
 SXZse3AFDSlMOBV9xQjFOnleJoNTsNWu2W4zfpJTtmbpOMa+ON4SgILqvM//XWPg==
X-Received: by 2002:a05:622a:553:b0:54d:5481:17ec with SMTP id
 d75a77b69052e-55ea9daab6fmr48489541cf.49.1797117443915; 
 Sat, 12 Dec 2026 15:17:23 -0800 (PST)
X-Received: by 2002:a05:622a:553:b0:54d:5481:17ec with SMTP id
 d75a77b69052e-55ea9daab6fmr48489161cf.49.1797117443449; 
 Sat, 12 Dec 2026 15:17:23 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:17:22 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org,
 Joonhoe Kim <26rote@gmail.com>
Cc: abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch,
 yongxing.mou@oss.qualcomm.com, yuanjie.yang@oss.qualcomm.com,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/msm/dpu: add the SSPP rec0/rec1 blocks to the snapshot
Date: Sun, 13 Dec 2026 01:17:21 +0200
Message-ID: <179711279340.3092400.10488591578505740624.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261007123945.1694-1-26rote@gmail.com>
References: <20261007123945.1694-1-26rote@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXx6n00zq0axXZ
 p8qrPXH59BWvtQX5pzE06dNL6TVnpoQ9R3hLF/MtHOkM1U8YJbKD+lrC5875c4Kl39PhdrFdDMP
 XKRCRCjC/j0U/MwKT96MpKKg4sAUJrD02F/R5WjRWUlPmMGaCyQAAl1WWzcmSeGWvFvfIrqvA3r
 DVKHdSeko2Lh/xwvUcPUVvrGjkwQf/teJ1Dbi5+aCfxjz1Gw02ShRbMgujgdF/XNDBYW4QT0n76
 IXgIOmduk+4UB5iUH7EIU9Lu4E7Zc1K5MVEZ8RD6WauVsIlnZ/QfhRZSLD6tChmMxJpzu0dtkls
 BioYWl1FICE8J+ub/FWfOjwQjljrYW9336q/Gjb+Tk1dZJsLha7eaxJ34fFRwpJ28QNazCkkA5K
 bqoGpW1DkvIxkikUEQqehAGAnRusZ1SAvZdijF1TUL/VD1ujyv/Yo7kGahr5G11d+8MKW6VcbjV
 tJVTLosVJac9H2B2pOQ==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1dd604 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=e5mUnYsNAAAA:8
 a=s5JHMdqm-UuCYFehMJkA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-GUID: 4bHjLaVf8-uFCmg3EjRClhh-clitckxs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX9J4OCqndCc/R
 Na0+8qkzF+av1uZSKd4ahyd3MMggwRtD7sFf+EqqWi5GtBIrVpjQsaqH68GcSBjzpRDTk36Cj7E
 mzHJO8MAN6ggqoLT+6X4xRtBJCbxbd0=
X-Proofpoint-ORIG-GUID: 4bHjLaVf8-uFCmg3EjRClhh-clitckxs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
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

On Wed, 07 Oct 2026 21:39:45 +0900, Joonhoe Kim wrote:
> On DPU 13 the SSPP block is only 0x84 long and the fetch registers
> (source address, size, format, multirect) live in the rec0/rec1
> sub-blocks at 0x1000 and 0x3000. The snapshot dumps the SSPP block and
> its scaler and CSC sub-blocks, but not rec0/rec1, so the plane fetch
> state is missing from the devcoredump and from debugfs dri/N/kms.
> 
> Add the rec0/rec1 sub-blocks to the snapshot.
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dpu: add the SSPP rec0/rec1 blocks to the snapshot
      https://gitlab.freedesktop.org/lumag/msm/-/commit/eec71827d103

Best regards,
-- 
With best wishes
Dmitry


