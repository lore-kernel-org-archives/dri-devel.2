Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A7B606A31D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eIaLKKBk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i/ilHM+Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9475010F130;
	Sat, 12 Dec 2026 23:18:42 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AED9710F132
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:23 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIaN7i2188374
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ijBBmr6Mu9lYF6vnuwL8A9SNpyVoFqCJFNfusfa0MfQ=; b=eIaLKKBkhzk6KkWP
 Qvnd66WD33hhQWVQapTWc7TOr8dCYzqOwmHVj2scR6LFz2KIZoV95T2V4YBm1ZkF
 49a5aVGRcO3ms9ZuKPo7duEo+V+LJkaeZ/uLpEfCTuX3v6YX3C8BaLAf2079VIGP
 rSntFj846114saWZ7wrerfOOY4KT72K0CBsCP0RSNWs2HCP2ZHSQeAjmwSnUtkMo
 ZHzwhUlt2vtlOhli9VMK3dQLxA4mNeuNljvH7RJhbcDYOJepSphgnmrfpvNf1B1m
 Si0ZEDqiME7rgihFNmwvVRCOz3UZP5xWxDcmprM57U4Qe8lQLizS/kuubf+tlb5w
 Q8ZXtw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq1mce-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:23 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55d7544d113so44686661cf.1
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:18:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117502; x=1797722302;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ijBBmr6Mu9lYF6vnuwL8A9SNpyVoFqCJFNfusfa0MfQ=;
 b=i/ilHM+ZPZ2Tm5JvIHFwzKQXmF37i0zYZ7f6gZQeilUfxT6LduKBfZmPYF+LNB7Bqf
 tjs11IZL7rwQ4Q88or8jgrBhG2lOjR65y8iuLlFkq9iCMaj0ctgjAtXTKulOahBat3HG
 Vl5HCSAwt0oEi1q8fhue98XOWHVds5v5gGWYkTsWWY2Oms0UlamMmjd46+h2rHoNfeA/
 OKAUFNqJAMqDFcoFBfobDqCsNDCbCdKyYvK42uEPTcuMeGwHPMNUPY3mXdLNwqFsyPgf
 waSVfKWzink0UK2mD+nze4pdskQ0Mp7X1LBnYsW2bEGHX+N3jSo0/l2yWwCQguTexnYk
 CESg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117502; x=1797722302;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ijBBmr6Mu9lYF6vnuwL8A9SNpyVoFqCJFNfusfa0MfQ=;
 b=SdP4KrSrly2Y3gyt43DFBfYS4zChiw3RzZ43CffXABZnu/NKiRSkKuQeDXCBSjPqhM
 z+WJT9YjxeUV26M9zC8uB0NxDxjB/SaYyE1BvcTLWPR8z0FsVhTuUlwpatav/foIUCFf
 B+sxFIXIiYE7Ko2AqrnxrgiaAbUIvSN43CdEoY4e4jk/VDpUtz0XO1zyAJlp0dUNgQ4U
 PHka6munnZHYqC3KiGLa58cmDB84VNL6dgMEcyslqCkwk3WJq6EZY9KwcHd4ZL7PKESk
 Lydyfc1WfYbrWyDX8CAZ0Re0Ioy58qbXnFokkgpGB7VPWGLpTx4WWQCk6wsX6xCLrkYE
 ekPQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG/zeNDenVQMUaqraSj4ZYlo+TUHp1mWumfqBF9MBLQyhqml6gqM0I96c+fkkfyVpC98MImTDoL/Ng=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/hgpBO/H4awuqyfImww1k67PF0UI0Bq6OXBYE/EuSe7kLJUQsJ
 DNRsfliTGdFGbduNTtqpCV6y55ENs4G3P9IfJ3yoZXQZED0q/CoK7Ztr367UE8psos/RjV+q9A+
 JzCp374uTi6nB1ZxIOMQzWNKYvPvYSMACAL3m6LO6ju0aKOxOykNfYtFaKsouL8/L0PTow2U=
X-Gm-Gg: AZFdTZc/pKKJmcV4JaO22tmz1RvkeB0+xrvckZ4DHUXK03zBS2qhVPnmjSvY2O/xF3h
 51ltAWqI846ZtLcPmmrxaKUpcgtCcZ7rucgY7WSFALZr6q4Ipe2a3E//zq0TQ9R4ljhK4L+tmtC
 50kVHNpIH+EndzzZbUYyu/DfBBV1hn8ImgUMDx5bKHu3pDxTwbZtSpOdYZrwoUvAASkXrhWb30u
 NkbD/27SziBPSsNPg3trq5V7J0umqBuThHnOkLe1UH80e70SC7kML/RtsYki+RrCd6lx5fT17sD
 KPQRAY5abok/7qJw5Pm0Kvy8eijNPue0BHWYXTvlnnWPCwZfNSqi5SiSeIHjDN+QbZdVbPoGBIs
 8BY+0/DYD2iBqn63EurQUVtl71qkNdaTvB9JDX0ZocBEzKNXPdpDyaJVrfry1hdqBJW37aT40tn
 iTZ2DMU9kep3khsxm6PXM+rAQylO3k8Egvw35/fkQy7qEv+y79LR8WRYxSytfkfg==
X-Received: by 2002:a05:622a:353:b0:53e:82eb:c111 with SMTP id
 d75a77b69052e-55eab58cbb7mr37379151cf.36.1797117502297; 
 Sat, 12 Dec 2026 15:18:22 -0800 (PST)
X-Received: by 2002:a05:622a:353:b0:53e:82eb:c111 with SMTP id
 d75a77b69052e-55eab58cbb7mr37378781cf.36.1797117501874; 
 Sat, 12 Dec 2026 15:18:21 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:18:19 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Robert Ijtsma <robertijtsma@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org
Subject: Re: [PATCH] drm/msm/dpu: sc8180x: restore dp_phy_intf_sel on runtime
 resume
Date: Sun, 13 Dec 2026 01:17:42 +0200
Message-ID: <179711279323.3092400.3407711528181610553.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124-drm-msm-dpu-sc8180x-resume-v1-1-a6201f43136d@gmail.com>
References: <20261124-drm-msm-dpu-sc8180x-resume-v1-1-a6201f43136d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXzuGHQanqFkaP
 9XuGiCbKDv3+SXBt/l1rPljdxpiYq+jzKdM9oT42no85hB+lXEf4CBbHgrmLz7TIAJrPXdVEbFe
 YacgFqjT/WyaVGjrH7mofb1Ntf8g51WpH9MX7Ad6TKOb1AQqBvhtI8wkkEFs+3fwQCSE4QcKEnA
 n7hEMy4wv6/zbKQiTXpFBDDsGEnOokkJjKUqylLNMS9qzxw9GOzk7u9GVgstC2FvkXd1neJmmPv
 HXMWahp1zYLEhIS6W/hptqASRIFk99JqVQxK9aWsOVYRunH0dwZXoard4tx9ddCI44N2a9tSyS7
 CVipk2nrZdMgn8QAZByeS2tAbGgeQwdzWYOrTZg0F95520wQffBXPudAtc2dEIZrcE1BbtL9N1k
 DvABjMTU5qA4NX86pFch+wy4gPSRz3vvepZ151FsoMdIWBxUgdBRuEfeC/3ElD/Gc8Gq8CPb34E
 3PtEx5J376v3Ha3r4RA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX5a5D4IFsWxvq
 3aWTTr0VLvnIqGpgFw07rs7GAeBXvHerwG8XyGKpfE364ZWqbJvp/8D7CZIUCumjUFs3u0U6d/O
 Wz3WxTkHJ7HTm1qyIYwSrgK7N/7+EZc=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1dd63f cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=e5mUnYsNAAAA:8
 a=8zij-UuuGwXvM3LG414A:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: TmnFPibVaqDpi4-npYcA3_iO4PkW88YB
X-Proofpoint-GUID: TmnFPibVaqDpi4-npYcA3_iO4PkW88YB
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

On Tue, 24 Nov 2026 23:46:52 +0100, Robert Ijtsma wrote:
> On SC8180X, MDP_DP_PHY_INTF_SEL is currently programmed only once during
> dpu_kms_hw_init(). When MDSS/DPU loses register state across runtime PM
> or s2idle suspend/resume, dpu_runtime_resume() restores VBIF memtypes
> via dpu_vbif_init_memtypes() but leaves MDP_DP_PHY_INTF_SEL reset to
> zero, misrouting eDP/DP output after resume.
> 
> Factor out dpu_kms_setup_dp_phy_intf_sel() and invoke it from both
> dpu_kms_hw_init() and dpu_runtime_resume().
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dpu: sc8180x: restore dp_phy_intf_sel on runtime resume
      https://gitlab.freedesktop.org/lumag/msm/-/commit/a344ff0f2e18

Best regards,
-- 
With best wishes
Dmitry


