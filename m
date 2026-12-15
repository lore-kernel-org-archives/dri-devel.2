Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44CCE606A336
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F829ocWN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TZVKxZfK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF33F10ED47;
	Tue, 15 Dec 2026 15:54:50 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F48F112092
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:54:35 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD1txj3493832
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:54:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 jyy9NObLGNr7kPLSRNH+PrKl/9cHCAHV+ktk5GZz3y8=; b=F829ocWNVTEe1jqS
 9HJPAKQXPqzNER4/fODVwsaEwXEjbqSmEvEYX/+dKV4CcI93rpn8FqJ5MqhSfX9b
 1fi5hdyXyROdNc0DEfoaCnNaaK3CFBA4zcAuBbWPgadcv0QznfUn6yF1DnidXzMv
 kfYA1nw0o/ebB95q+kkPqtkQ1B4UQ/vy5e/9ckp/3sTfihmI5bIjnXv5wanvpovZ
 buKEZJqMVfuGG73JCXBX2hrMAqaIc6gjFNU/srEE93moL79jawLrR2jTiw0oc2I5
 mlThwzi9Mvhr/6htl4JaQKvfGYvY95aY02HwBcnNFDJl/VUafzl/ydg96izadfTh
 0qV1pQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjab8w5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:54:34 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55eda8eedfeso11757651cf.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797350074; x=1797954874;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jyy9NObLGNr7kPLSRNH+PrKl/9cHCAHV+ktk5GZz3y8=;
 b=TZVKxZfKvdy7EWlTI7OP2xxcX3HfXJ91+bbZUz4Ir0naowHhBcx8NSegQ7e0kAhTAM
 3LsxY6eGJ8h6mvbw97zdeRSJ+YvCACDU2k8wclFsS7OAC2+Z3TkOceG64ZDd3Mwu6FP0
 mXiqeBVP0f/za7aQHJkjJzQxUfGjwGZCA8ag0ahMbdvBcrYtoBr+yzsbmE9bc+Zcfqvp
 BB8JCshfd4laQR2CrgABSHUvlCGSppQrw+kmVsMomg+ktY/h/t3nictScrLqn5mDJNcB
 m+fIE9xoGqQTW6NLvvq7G8fkwr4jnV5+5bhEtGn2VXh/aqJU3kGMZpewPhehovIAybKC
 TNmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797350074; x=1797954874;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jyy9NObLGNr7kPLSRNH+PrKl/9cHCAHV+ktk5GZz3y8=;
 b=VIOch9CursnzUElF0d9er1NLZqxB2vF0Ym2yaXzr6X8Jaa87TD7GtxMLIp2bO6JTE+
 vvvph2SZOLBw3o3FMYXXFiCXVuZuO6JQX02HeOTzAsqnx/4rbZJULCBG7Dt0dPGmt7Jq
 9TyoX91XrAL3MwM9DMuWxn4/RY77XuqYEe0Z34rGH4t22yPZbHpWqRFXwpCCa7QUshtG
 u13mQ26YL7Jd2HzW9j1SATYfkfSoWQV16C4fc3ahUWXHJEdt6k5eOnknNn8mGrCmr2Vs
 hl2ZFVmIcUNeuxzYd4450I5l7R86pMnWqMzoMM4Fkibqph1aBrFXQi4VfLKVg1wPVAkF
 ZbyA==
X-Forwarded-Encrypted: i=1;
 AL+hErFnZzuQxKJeJx4atnUXOQEGIVIDxPiZauCkBIzaBnP7wtRf48fj2Oknjs8AiXNTmfjhOaWvd83vlrw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHpxAyUdAO1o18MNeQWnjHcpx0ynLPKV1qm2zJm7koIiquVQ/p2
 99DYP+ZJx3n3j1s4U7ByImi0KJ9nFPtUjaF9uvT5Og1zzd75d4OmxD+Ivyjs7ec7NZS1Tl43Xb4
 sYEGF51rOksvhq6nx6WA0nYka3FpP/ABSEeJm4ROLNYsvhsSeTuzNbvDixZ6bCXzab+xWR1E=
X-Gm-Gg: AZFdTZcTXcPNMEo9YOxhU07Ob5SrP5oIoy8RYGwDOkyy24Siw0mu3ICDNFkiLw5nmue
 f+p/VMwudPDRVRWexx3/RGxgISM6LUyvdd+SoNcmPtfunXdE6Kkl4MreGDWDp1PfvzD9fSlulJJ
 M47+Nb51EbV1NFFmPiTlrJ85RWc9SWxQ9eugRjWKXhRbk4xRBdDg1XbGJ5Ixy8H1ZTiZ/Gf3mpq
 ZdovlrGeqpAsk8nvvUsjCqzeQGAcZK97ODtx/MMb//mAH47KNACHvy3bHXGLtUhDljkMaj53GRh
 FUMQoJldXKMQqhuhgxJQZBdA5CfXHaKV8XueuWWfT7v073WggqxBz5oEYBcSH014qxQ9sCdZe2V
 2WSANTEvwWk7122xGVfxlzsZCVxp33GhImmWhii5bMC58YGdj62wJXYi8NQx+t52t7eSX8BBaU0
 suT8ovYLM9WO4pqDvUkvGMJzyu2ZQp5tc0q7MKkwgLKHs7aXUxZ7b+rB/YHh4Mf4M1p7A8BmzO
X-Received: by 2002:a05:622a:7b8a:b0:560:2e2e:fd9a with SMTP id
 d75a77b69052e-5602e2efe48mr42336481cf.49.1797350073786; 
 Tue, 15 Dec 2026 07:54:33 -0800 (PST)
X-Received: by 2002:a05:622a:7b8a:b0:560:2e2e:fd9a with SMTP id
 d75a77b69052e-5602e2efe48mr42335851cf.49.1797350073107; 
 Tue, 15 Dec 2026 07:54:33 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c54043d4e3sm556400e87.75.2026.12.15.07.54.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:54:32 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Bryan O'Donoghue <bod@kernel.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Jordan Crouse <jordan@cosmicpenguin.net>, linux-media@vger.kernel.org,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Robert Mader <robert.mader@collabora.com>,
 Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: (subset) [PATCH v2 0/8] drm/msm,
 media: define the UBWC buffer layout
Date: Tue, 15 Dec 2026 17:54:29 +0200
Message-ID: <179735004975.27374.15240727808991324667.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261106-ubwc-format-docs-v2-0-82949f88f030@oss.qualcomm.com>
References: <20261106-ubwc-format-docs-v2-0-82949f88f030@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX3BaL0FPagvJb
 6vKA6S430FOXE8v8DR/1ewHQWEXAGXrKCTJgU97lpfAI9T6LYEe6ToqUKtl5KsYSqpy0hximQzN
 zZA+iz2E7IY3oTINgeh/wjH1QAz0rRA=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b2162ba cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=0ZTk9OPTGWwGhhKpy7gA:9
 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: UjcoKhU0R3kPXdqjBaDxRv6a00cI5QPp
X-Proofpoint-GUID: UjcoKhU0R3kPXdqjBaDxRv6a00cI5QPp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX2QvTvQcYUKdz
 ELChvWXlA8lTMj3V+R6MrdfDyzTegtpsF0zFhtxUQ7K1U2pNYjzUsP4foNAZnPn0C92Jr9C6xfB
 usd2FTVxwHrp5t84TPien5OuSTIHTQ11z0buOf9lHWXlrpPeCqTJLt4om8Mns9AER6ZIxulCmY2
 T+eZlJrjIBBvNNWVWbWGLRQdKDLtN1gCHH3wtxILRSZr4UGpaoUPiTm/uVj5CBj3szvXI8voo+O
 ymnlAB6mlSFCPEoyY2BkHxP+/6a1CBhCQlklpigi3pN0V4MivNtjfzTGJYE3L/FZePCwMZgsWxc
 svsnuU8NT/e55Zt2VkhHobU7I19hDgoBpj61yFIuULfwgLVUh1ik3R/wDUntU5QLLpJtsCkbv7b
 zaj6XOfOPFo5UTjsmG762AQxE/dkYTYo+SkTsxu35tlD9FCO7qzp2NU5re0YsxL6a1AVNeysFdE
 Nd8LsLv3fRJd/Z2v/bQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150063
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

On Fri, 06 Nov 2026 15:44:06 +0200, Dmitry Baryshkov wrote:
> The layout of UBWC buffers (DRM_FORMAT_MOD_QCOM_COMPRESSED, V4L2 QC08C
> and QC10C) has never been written down. The V4L2 formats are documented
> as opaque with four or eight planes, the DRM modifier as "macrotiles".
> In practice the video decoders, the GPU and the display controller
> exchange these buffers, so each side has to reverse-engineer the layout
> from the other drivers. Nicolas Dufresne asked for a contract to know
> what the V4L2 plugins have to compute when passing decoded frames to
> DRM.
> 
> [...]

Applied to drm-misc-next, thanks!

[5/8] drm/fourcc: describe the Qualcomm UBWC layout
      commit: 6362d9ef102b9333a5089f4ce2df928318817ad3

Best regards,
-- 
With best wishes
Dmitry

