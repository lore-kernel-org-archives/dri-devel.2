Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32B9606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gIHWKlHS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QOdr5R34
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 18F0E10EEC5;
	Mon, 30 Nov 2026 11:13:31 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2416E10EEE9
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 11:13:19 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUAbhoG1509542
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 11:13:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 T0yxTAMnlAt1CWCiiSBCtKrFJ7pLJMNLkbu1KPQxrh4=; b=gIHWKlHSFc4DjnPA
 /Ya+yvD3E6++B/yrSWZuB273YlTiMGvkq/0RCp8jwEAfLrWQvnjFFOoIRjkUEqkl
 k51Djk6oQWKZBeE4xdcwrK2VPBZsxWycuauUj7AfInDKSqU4ScaP5Cwlqmv1u1+7
 cDcNdcN/dWW8cp8aCgz6XSq8oelYoSr/+7rwFyornjAKYsm1+WiQVKw8Zx19+yzy
 f9fZWtfnbLuyl3z7CqsfdV4TZkjyr47JLcyrpeZcAP8TEmjvTwl2aht+r/M7d0Gn
 yLjN7eHdlVoRW/zHGCL1B8Y1mF6Rmzf3/yAyjnoCfRyPtxuTB2CC2K5T/lLQSK4r
 Nud5DQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dr8mb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 11:13:18 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-530cd3dff25so25065091cf.0
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 03:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796037197; x=1796641997;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=T0yxTAMnlAt1CWCiiSBCtKrFJ7pLJMNLkbu1KPQxrh4=;
 b=QOdr5R34sh3v9jpmk/EgzzyuPzpD8niNz40xm/4cpMW2K5MHXCQ8Ly3mtFpWpNanKb
 pmeb443oORnWaKHk0iTaqrnmxlTE8z23C1vNbcL6kvSidfJXlkFKjLE9Ou2ii3+tdc0M
 zkTrSoSOfhmp+ZBA96ZL7K3AT7gFmJ20zFNdoLtRYOHGgCSqCTnDAKIelqR63Bzzv1rj
 9I0XIxGQilSqrsFdk+3fBcwoYuJN87SzAkG3qQA8H2UaRTD3KcloEXZ/AXDz/inVVLHe
 9wkbLUXl+yqt6leozTCEv9ieAT26mjiYVGpGTfoE+RzCEp7EaLBHZX57dZ+5cX7k+wju
 b6bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796037197; x=1796641997;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T0yxTAMnlAt1CWCiiSBCtKrFJ7pLJMNLkbu1KPQxrh4=;
 b=wjmyDyYK1X5Ko/fzT8FUhB2OP1VpuMImhJBB7Xvc7tdIt9DFrjUEH6wIeiHTdhwmaO
 p3BGbfpVPsLSWesGHAcF4hPjyHT9sJVE8dleQ1JQzmhzL4EoUEJD/FzbxbVIaR1wdJHN
 LvyBhxWdqQRS78Zk0cDm0Nd3vXJaxH95vTqRZU3P25cPOzpOJJ/ngwyzlMbtY7IcUM7d
 XMedX0fEpTZgpDQjtn6LPlPBnLnr7guRei2OfIEZjRSE/WVUMt2Q+5YK67dQsTl1RUed
 oILPIsdFb7KPZOmScFJPVs36DNnYKPAc8NwsH4bregtA33F8uAzgFKWOr8VjMzAcvCns
 6qUg==
X-Forwarded-Encrypted: i=1;
 AL+hErGZES3mZgNjRuAU0+ncQZU99wF+8juNUyU3vhLcXEb5krO5Bd68A98lcKa0HwmQmhD9mAoSuS4kSaY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/TMFbvugA2yXVLV/nCh3D/uB7x4xsnSzxn9PWMslBxBie3kOiZ
 YR1jHkOSoeq0VQmoRLHqZK6tpk5BzoZmJfrdha9e08r73VyDSHMBwVGoAJmC35TX9eXrRevVgl4
 rWjSL0Z0ThElImIbGo57gaKTQzG4t2nHFp8haLHgD16i7TFNDCV4a9XdjSTxqZOi4BSao44M=
X-Gm-Gg: AZFdTZd2K9NVjLySKYnFG2M7v27IKxOVmHfXL7yVd4zJ/S9bJSMpWKsJKFpizGG+T1A
 CvkclKKaA+MtsW/EH6zHaVfsfmiJLhdFUamJ/ZqMUMm85/6mqWPyANMvkKe0myQsBoWa0zgAhMw
 C6/9rN0oH+gVDlQMJfubF4CgU7Zm2RgGPLLMw9vBJSHt4kYBOj7E/0n3hoZUAt+Lm4xht+fUJ1w
 GoCcbuHPyNiCKvhFjRjpSJtAib8HvhhuzdN2EoayRK1W/nRBSXT5x+p7PXZoKV5sycZYcRGh6EI
 MxP23ogRTmIr/NHE3ucvxjtelJmeZb0VkObf9OTxQKcbsy1yMaCVWW7x3eSUqjQlw7KVIDALfAQ
 ovtJnG8nIR7YqHwvbzGlAiifJ9lfZxT3xQWcwHusckkstA9uTjYLm4R//cVGqDYyWp03weoc=
X-Received: by 2002:a05:620a:6e93:10b0:949:7fd2:6758 with SMTP id
 af79cd13be357-949ba68c353mr5567796585a.0.1796037197578; 
 Mon, 30 Nov 2026 03:13:17 -0800 (PST)
X-Received: by 2002:a05:620a:6e93:10b0:949:7fd2:6758 with SMTP id
 af79cd13be357-949ba68c353mr5567791785a.0.1796037196973; 
 Mon, 30 Nov 2026 03:13:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513aec3c60sm1116015866b.50.2026.11.30.03.13.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 03:13:16 -0800 (PST)
Message-ID: <c3acd30f-8b9c-4145-aa27-6c65f02751f8@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:13:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/msm/a6xx: fix error unwind in a6xx_gmu_wrapper_init()
To: Elkin Cruz <elkin@google.com>, Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 llvm@lists.linux.dev, irogers@google.com
References: <20261120192446.2874087-1-elkin@google.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120192446.2874087-1-elkin@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: jsWdlxCoL0i18B-daoZkQB4WqzP3Mj8a
X-Proofpoint-GUID: jsWdlxCoL0i18B-daoZkQB4WqzP3Mj8a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfXy+zTREmHMvir
 sjxhxjdstAV09AGflrn+chMNYOr4cJarbzhYBKvktiqqy+gCD+QFeF0GV+8IYPvwfS35zjZjiuG
 j0CSp53AwiXPPorYbsiSrZRTH434x2qv6mH18d4UKVrsSLNI0BKnAkXXW9Jcs/mihcdmiun6Xad
 36I0/DAT1kEmFWDHBxYp3STpTkqzULWV6fdTnJxUhQxVdI02VQP1YZj48JtCL8d/FVFZNxyvAOi
 QugmGE2GbkV+N22gy5s+eJ36EpdKKl8yRqhTjYD98QVvCKN923w5vt86OkEAbOjhRkogInah+h0
 yOafF1T7gVtxOKLn6nIfOkUFxvbMU8LZSUiUsbTL3a8tNXwWIf7pNIlkeYSDiOObAEAEizk6W/L
 d2+Cm/ke7CU/8llWyHQ8dW9X2qUpFpqTOwKReCcrnJtpUIEItvt5PHjKxpKd8Obmon/plpb9ycF
 DCxyhlpIwtYXvw7Adjg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfX5tVbNBt8t0MK
 IgOGB5KqEHGSd6rCINAJCfXu+ZQfC7CXmuqzZs9cXoGGhAit/3BxDEcyWt46GPjy34gSQ4oYMte
 WGyoAvUm2aIh3VZiNAcPTcK+ux4DMVw=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d5a4e cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=1XWaLZrsAAAA:8 a=EUspDBNiAAAA:8 a=WsYem2OSDvz5zNrDN4YA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300044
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/20/26 8:24 PM, Elkin Cruz wrote:
> a6xx_gmu_wrapper_init() has three error-unwind bugs when initialization
> fails before gmu->initialized = true:
> 1) When a6xx_gmu_get_mmio() returns an ERR_PTR, goto err_mmio passes
> the error pointer directly to iounmap(gmu->mmio). Jump to err_clk
> instead.
> 2) When dev_pm_domain_attach_by_name(gmu->dev, "gx") returns an ERR_PTR
> (such as -EPROBE_DEFER), goto err_mmio skips detach_cxpd, leaking the
> attached gmu->cxpd domain and its runtime PM device link. Jump to
> detach_cxpd instead.
> 3) err_clk: drops the gmu->dev reference without calling
> pm_runtime_disable(gmu->dev) to balance pm_runtime_enable(gmu->dev),
> causing an unbalanced pm_runtime_enable() warning on the surviving
> GMU platform device across -EPROBE_DEFER retries. Call
> pm_runtime_disable(gmu->dev) at err_clk: before put_device(gmu->dev).
> 
> Fixes: 5a903a44a984 ("drm/msm/a6xx: Introduce GMU wrapper support")
> Fixes: 15cc59ac954e ("drm/msm/a6xx: Add support for Adreno 612")
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
