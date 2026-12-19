Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15CCA606A333
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 11:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CoQlVAEy;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IzLiaCTU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C7EA10F22B;
	Sat, 19 Dec 2026 11:19:56 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D91DB10F20F
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:19:44 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BJ6ucBq2720507
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:19:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=EGfCW5WSUfTBsKjfGC6nzEeH
 9gyV+m38sqU8rvieIsQ=; b=CoQlVAEykRV0dE2fDe5XxXbzFgOprQFZH/7i7fGy
 C7aNxhZ6amD8PBPMF/BxrOEvPpZoH3J1jabNzc0b/MOFv32ycPBBVvZDo503rk10
 pVzDt+nRqyBh75SHfgd4cRrh93oVm4+nYjOqYZll1q5Y25fS6ZTxa2upaTY8F0Cd
 QxLlGBSXvLw7dvMgAbOs4F6yML7gGAKAL+KOuzcEEHFS/qPcKjDMNKnQdiAqHybU
 r+BLTIwUaaEstTtr2NVbMvVCGjGNhDd3trOz8O1OFO2LRI1qqmG6Bqqd3VVNFbBq
 G6hl1395q0NPqerZsQrWi9e0i0XR5i3GSHC//MlqCnaXtA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpf8p16-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:19:44 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94b03c45677so567825085a.0
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 03:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797679183; x=1798283983;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=EGfCW5WSUfTBsKjfGC6nzEeH9gyV+m38sqU8rvieIsQ=;
 b=IzLiaCTUfCpviVBJUISOXFuJywh2YbN1AjTAk7ZQMzenSuiRVz7oWrL4qstTGDgMWg
 93gonvNtxFNuKywOL+9AMmdMzdtK+mGWT23B2jcmYc/O2DiLh2OpVWY30JFs9867dA9y
 PllWXWgIqv0kHyYRgBDJJf/ezV2uQdM/FOwtP67gKNwgH0moM27psRhYMsr2fOA66Jnp
 lCbWREyhF02P9oWSii3V7GE9o267m8Z71El9xqA5QTcT+gYpMYdzVQUvPBIp+hjE9HkN
 +6OXKfeTThuhLfOqidMEoO8+60OyxEnU5Ta8K6A+v8Vc/Tdo5tskliK7T7gv7FMlBO//
 YIMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797679183; x=1798283983;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EGfCW5WSUfTBsKjfGC6nzEeH9gyV+m38sqU8rvieIsQ=;
 b=1dzhE8NC3mXxSSYeFV665Y2vIa13PBUfKGiJiLlqXSQTRHGfFNnyB9QgT6EXyUhj+u
 B06jA1nBerHnL6pz/+c89AhD5zcauJGlqQ0PCu1x1iuzDMD9z+0SwBgDImuIsoNtSdU0
 EAO+Ufk8Ie16aI7YBorCjbBDWdvZZW004Bb0+aBxYdhyhixIZS3V7KCHpUMh3sknMA+J
 XM8bLVMfUZq33JfMNZEWusFxsRxn7Bz4XRLUncyNxfPkYOwCLPRjMIy6Gkzg3vl9MpwH
 kssu7hwh2tJS/qDhcr//owGYyP1tVFS656cXMNCPBHLMwFUhRVrpYDEt3cIv4VvaBeam
 bHrA==
X-Forwarded-Encrypted: i=1;
 AL+hErGdwkIBwpU3VRevaGVqc/zpSxrvlRLKUg93ZZ+VUpFGgpdExAhXFmW1AMi8lKOKWuYAAPf2V0IXy0k=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEyqXpog5tevoOErP318ddSyg0j4Nk9sHfduhAx2zJjO0ncpnkR
 7482S2eHD7nvBkGlDXikqZIk3vKlHBO/+UR4NCIcOjOMcvm4zn/hY39XY0v2eLVQH22wKQNtTXY
 LFRCyWGWX4itC+pJL+6WwhWCJHHldoYkm55XuKEXQFb/DvIFx9xKd4k5ZcNWLOdeIUDqsMCo=
X-Gm-Gg: AZFdTZdTho6llXYqpaoTNlbFonBSetB+HCMebZn2gdbwEGbiCRQksDjKTCn7VNtzY2A
 Q+YqD4FLfFyESA5iF/M5fu/20SmW3Dnpotnz9nOdlZ/AuSbnFZqM5k+RH2qLBwlhIXT39e26/Gm
 m3a2Ctpxdhz9ay8Ap/VZtfQtHIaYgpKJig4q6d58poYlmZfD1VWzemI0zxcwDT7WRbbFeFh5imQ
 ipTZVTJMAVOPTih8t6LiJrCozxukzt7iKvJkXdy+BVuQCLCDW5utyfz7eIHNpqGMZ63nrnk1BZw
 hS8TF/7odGOItQGLzx5v0Mh+z+rbFFArLsqVpziQYXI0ekVCGTHEKwwm843x6mmkVd/Y6QnkFYI
 oZnjSeG+zJL5lDRBbh0t/UxMp4HMXmXY68hY7uN69ME08UkYeRaGS6DbIoK59FQuXcS5860QSKj
 kWPd+r6IOi8VFqmeoCzG44Tr6JHMRdno4AX2WZIE6jVZH2g2Nn1tTqqSD/+D+lfDoYrLNmhtZS
X-Received: by 2002:a05:620a:f02:b0:952:7177:b893 with SMTP id
 af79cd13be357-9527177ba04mr58239785a.43.1797679183123; 
 Sat, 19 Dec 2026 03:19:43 -0800 (PST)
X-Received: by 2002:a05:620a:f02:b0:952:7177:b893 with SMTP id
 af79cd13be357-9527177ba04mr58236685a.43.1797679182676; 
 Sat, 19 Dec 2026 03:19:42 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57ea270e8sm308369e87.82.2026.12.19.03.19.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 03:19:41 -0800 (PST)
Date: Sat, 19 Dec 2026 13:19:39 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v2 0/3] drm/msm/a3xx: follow the msm-3.10 kgsl CP setup
Message-ID: <mu6koxdfbyaiht6tfvcpgyxswaonnplzn5sabhbwdu5h7qdvil@uu5n6lj6qs6t>
References: <20261127-a3xx-fix-me-v2-0-839408d293ed@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-a3xx-fix-me-v2-0-839408d293ed@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: pgGsyFYtZmicm50rMfaeG9m9oY4XlJ-3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX3c8ceFN8BgK+
 ypREqVCcHOvraM57OFscf1FHHWsc9sHxHC5mym4aA/xpLVmqRmqtf9W5aazuNGB/TU/BoQ0okm4
 dje1LW2dujo1ubOySiZa+ssON+07Sw0=
X-Proofpoint-GUID: pgGsyFYtZmicm50rMfaeG9m9oY4XlJ-3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX39d0ApHy7nOf
 JBd7o4RQ7higR8XA9nRaf+6TSJG74HYlXQhY4oFPzbI7tr2AHDf5tLPEGjhZVEHiXUPL8r2BVnh
 3vvQXGoZRdwzxvgy5FYeXYm6zUM5PwcCoA+RkiiuL3Jdg90wUZQK+RJZs3OM/0J8k7fSANV/X9A
 PQIx5QV0QYlDT8KWOlb1pOWYrCA5qx3z7YL80VjhClei4rDzYYcRQVLBrbLf17Y/xJojV8i3nGO
 KVMIDAyqKLyGbUfhVIqIsSUXIBfbeUIRIv5Kcycol2X5kv0aisCDb5ZABx9OQIQrDbYSv57Jk02
 34aXG1J0zUJRhUJLtrSp31K0pUn3W3cGpUO2YWB2pH+ZjROcuYYm0g9RPnEuJsSOiepUNIS+ARX
 V2T9nhtWbl2INfrgcRho7e4rBpj6/GnwIi8hMeg7Z+HCrRdMkjJdRXrBaKpVXmDuQ3UZJYCGemD
 /ue48O+bTAJ2+wwXn7w==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b266850 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=okYBnYPwUx2WZjd7xLEA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 10:15:24PM +0200, Dmitry Baryshkov wrote:
> The a3xx CP setup in msm still matches the msm-3.4 downstream driver,
> and a3xx_irq() silently acks the CP error interrupts it enables, so a
> CP error only shows up as a hangcheck timeout. Report those errors and
> bring the register range table and the CP_ME_INIT data in line with the
> msm-3.10 kgsl driver.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
> Changes in v2:
> - decode CP_PROTECT_STATUS via register-XML bitfields, not open-coded masks (Konrad, Rob)
> - Link to v1: https://patch.msgid.link/20261111-a3xx-fix-me-v1-0-d81f50f1ba1e@oss.qualcomm.com
> 

Gracious ping

-- 
With best wishes
Dmitry
