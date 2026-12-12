Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A2D606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QDRnelN3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FgpJjDet
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 849AF10F14F;
	Sat, 12 Dec 2026 23:18:41 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E624010F112
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:05 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIablK443601
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 yjd6NLXb5sqJfpeIu9EzE15s33xWfYTGt2WS7nimSpY=; b=QDRnelN3fcHSolni
 LP5fSOALnystWhok9rosmo+5VxjFrr+2BL3vJfvo7aysSbTy4fvvrOhLXptMDYOJ
 DYK62lOiYa2nMSktKw6OrUXVgkHN/eVm4IUcOU2/vzGxaJeKkbKVcCbV09ltqfbY
 WbGlqc92jNDOIa9aruX6c5TKLNvRLNeSEv+nlazEwSQP+lCoZwW+1YcdXoUDCNPm
 yrLQtNd5QaalhSH+G3B0W5vilvmfUSpECju2Hgu1GomCtVnWUMQxKOXRbukzVjUv
 enBwD16d+RiT1u27vsqQgdC1Kzjwpb9qxqg044UpyVD3Tmmqwf8mr5YzCuvugpF6
 QNQvqQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt1m9v-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:05 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55b9c13273dso36860181cf.1
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:18:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117484; x=1797722284;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yjd6NLXb5sqJfpeIu9EzE15s33xWfYTGt2WS7nimSpY=;
 b=FgpJjDetLqZImQ270VjpUGobo2NqKzRPGz6Pvw6AeerFDV+OItJvQdxjFKC8aIHYaf
 xXYBzoLcSajfQO+9y5Gm0cHFVspMIZg/MZX5hWZ1mwcZbStqs0MwiXFF8h7I22UE3nJX
 CZZ6w7W0HnEjHGSLsOdaeN/b/GWLA6mY12XpyTwvUfRHDaK9Rg14jVdnRRLkVAfqAH2A
 fYFoih83h6cHUUn89KJOZ9S4Ctziiz3haSD4+ajuSDU5FXFMRfOe8DbhpqFOeb9RXvK/
 +pNxGFr70wvvCQ2DyV+0nqG/d28d7z+uEAqV0PoRhVJttsi3fKtELpOsLOUTUfsEs4qO
 hWJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117484; x=1797722284;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yjd6NLXb5sqJfpeIu9EzE15s33xWfYTGt2WS7nimSpY=;
 b=SXUGdOeBo2xByPDOLIq5jN/OcKu+YYdIcCv6GgxTqBWiQEs3qBzdHfQr+mIXK7N08D
 4DO2wQPtLbbo4xW5mn+R1glsi71TzTiV3a6qxR4dMtdDqy1aA261JcUUb/PBFNYJXFkc
 Qc+GxwcVHAZrnQXbUpzYvQp9sA2zsYgab+hYOe+8iFUKUbcLEABIpPiUOF6mQE5QowXE
 QfLCDN25BoiTP7nw8zUZGZYoMq/dhKUIaqkDaYfRv0PE3SVk+TOqlbJoMAcuW4EbD6Qx
 +JWy8amPLSjbaQuvQndg6yie0majxRRDTcCT6ZzTYcP6a6OiQk866sMDJ9lY1qNtgkYy
 +C3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErE5/oH8PyQmC0DRXp2VC5zUenPNQNpcONg4IjGldtw4KfHnZBeA1EZ64UVyx+VFjWS1LdsxmWM0ddU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8kvVV+MAX65ampGRI9EYWsTofca67d9dLmR1rFKyQ40RNbUpSe
 oJHEYK65Ik3mOf/kd906ISBhaYWrG8NpUTa/nIf/bFzynfiyX6FVSkqGFVk17hjtsNuQmQ2W+8k
 b8iL0K+cLehwu9hZcx2Ls3G+RtEdsn1vd62m5hF1iCiVTtdfRT3H8E60SyDbMUB4WLmRHlos=
X-Gm-Gg: AZFdTZflVxBoyjAfEOLnpAUteqLNoXXJ61Bo2+qqPzEATaFmjhuYY0oT+mfE/bxpHIt
 bcwWAtV93CqsspPTdBnBi49gSVweUIJOqHvaXzxsLPdhJaEIy+2oeLE/rI+Su5/gFoOy+gcR64k
 JjUb0efVJ8ri9TCe80t3jcQe29KH3Cd5FflnrVjNEVm2xnvQkn1bePm38yxFqMTooWCWofkfnWO
 HKnoXtJCZQH7ul5fxz5vZlzjbKwC7QHIm9ynYrScsfOew70WOfG/xH1ThKLVC62SakQNjO8peOp
 Dhv9lgndbJ3DI9wxlHwbLMARKckFcLhB/D5ESVrTSH2VdmOIXBa/X8i7GZ5tBa3s1lKdbJz7NAo
 AhQoXtnWMzjp+n32wnjt6p1mD+SxUmJpCIsBZ7DHjLMQnvHDOSErpFtXwxd7owTYsIcqujwV1g7
 7AKiV4Oi79cjeLCaKc/IB7+nH4R5YE8jvUtR4OEOViQyzydVZYi1pEUftRG3FfpA==
X-Received: by 2002:a05:622a:14cd:b0:55b:f867:6f4e with SMTP id
 d75a77b69052e-55ea9ca0fe3mr44109021cf.5.1797117484524; 
 Sat, 12 Dec 2026 15:18:04 -0800 (PST)
X-Received: by 2002:a05:622a:14cd:b0:55b:f867:6f4e with SMTP id
 d75a77b69052e-55ea9ca0fe3mr44108681cf.5.1797117484118; 
 Sat, 12 Dec 2026 15:18:04 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:18:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 =?UTF-8?q?Lo=C3=AFc=20Minier?= <loic.minier@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org
Subject: Re: [PATCH] drm/msm/dp: read eDP sink caps from .atomic_pre_enable()
Date: Sun, 13 Dec 2026 01:17:35 +0200
Message-ID: <179711279302.3092400.13876547326340495151.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205-msm-dp-edp-hpd-pre-enable-v1-1-deb11e490e62@oss.qualcomm.com>
References: <20261205-msm-dp-edp-hpd-pre-enable-v1-1-deb11e490e62@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1dd62d cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=e5mUnYsNAAAA:8
 a=l75bb2tBGa0Q4pMuiaIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX0im06b5hJ/PF
 n50j9srmEgfE9rkNn2VX+/jZHtPkcG7Wd3aazngFd/9ARr+NhE0DRgQBu5kSs5i04mlrYGESbZe
 PEx+MLBcqzJ0cdo4WLUAIV8b1BLgrxhVJ/aUTIsvCsq3J/EwiS6V8eUkoIAkvh219/1zkyR+jMZ
 x78iq3ysLsFo2QkFJe9lPSWKI2H0LkPdDYAp9MKrq0fs6AhuvsG4pyffTVnIflT3ffR/lHJxmmw
 pfX259IK5sxPX/riBfj7KoicweS/gixRnz288b4q/6ZtqusRJ1elgZ5pGBvZ2qCbZhLQuyFhYME
 tvHn89Ztd9BJgPphqCcAsfWIyiRNYZ3A47B2siePpw+BBof3f/RHVPFgk+7nyc5UE3NFovIn9u9
 MGbe3p2gzmCGCOhE+ny1L7EFszjan685eDT3qUv6B7Xe6vQOhgXgJctZP35vmC2iT57tGMHUht7
 J26S7IbBA/0mV5/p0vw==
X-Proofpoint-GUID: NUqmq413JZtWihvR3UdzhaAxIOK2RWmK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX7s9egDXUnEnq
 bi5KfBs/VkCPrVWVuGtme3YAdW87y5RANh2iisMLpY0DN7Kg1fK5XvAXHitew8DFlfPzGnlHNne
 mSCTNDMI0eMT//qHK1Yfn43S1K7F9Yk=
X-Proofpoint-ORIG-GUID: NUqmq413JZtWihvR3UdzhaAxIOK2RWmK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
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

On Sat, 05 Dec 2026 00:11:03 +0100, Loïc Minier wrote:
> eDP has no HPD-driven plug event, so msm_dp_hpd_plug_handle() -- which
> reads the sink's DPCD and fills in panel->link_info -- is called from
> the bridge enable path instead. Since commit cd07d6358840 ("drm/msm/dp:
> drop deprecated .mode_set() and use .atomic_pre_enable") the mode is
> programmed from .atomic_pre_enable(), but the eDP plug handling was left
> in .atomic_enable(), which runs afterwards.
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dp: read eDP sink caps from .atomic_pre_enable()
      https://gitlab.freedesktop.org/lumag/msm/-/commit/d67a92da1ccf

Best regards,
-- 
With best wishes
Dmitry


