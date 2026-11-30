Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30AF0606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JwTbRCDo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NDR3Bpg8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9356810E1BC;
	Mon, 30 Nov 2026 08:49:43 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B967010E0FA
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:49:31 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU8kHwt2914378
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:49:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /zAPC0zSqBTmbiz56oVLzcRqKIgmCLXkk/5dVIh7YdA=; b=JwTbRCDoFCSv/sYg
 dSDa7Pbwq4S3t0iDKoCn3te1VOtIBm0L1Z5yhvKgCaOEs2tMFlcVX5OAFEAIBpd+
 heqfoOy43DozYm00EHmwcjthfvoOa1D4l8uddTLzzBiTEStHqBDVZezTpzP8hSpM
 xOSwwNbK30YH14WuUT8TI2xGsctdCiZHQdhThmN64+tNLOGoOUdA2dRRBoiAmtD2
 Z6cMCkRw0KfvMhY+OZmWf9leaVsDW0M8SJo50vMBOszUq8T8CcpDjUhiCDLaTOcY
 Ph2gqs/fqhoItmQolUu+SbYiKuuGYWG7BTk6Ka+rzoz1nq3XU0erF8Wo2RwKJF4S
 P07qDQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qpgsf9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:49:30 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55cbd8c22b1so16679141cf.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 00:49:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796028570; x=1796633370;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/zAPC0zSqBTmbiz56oVLzcRqKIgmCLXkk/5dVIh7YdA=;
 b=NDR3Bpg8QOsReovh9McqaTCMifg11Y2UPHhvIzejG1x5XPYRaKQlm446R7Xm9fB46/
 g5gwpT/AagDrChLlSzuv/5MlAIS3fntx2E/DmVFlLPYuP6IndGqWp/v/adW45YKiaZmS
 sgDd9sf6vy9wogVcOP1Y3febGbUYVrRRwuX7NKFfqf1DZ8x66fcxLZXrXIHeuG00o3tq
 nnrSsRgw6UPG5a0iy/nshmigJZRHv9uQ0urDosDlalimeTIw34ek2QABcJ2C+5sWh3RZ
 oqIY9SpqR0bWWac4UwG6wk2zLLpmqAgNZjXlSGVJp8d6JRcjxVMjyGFyzyvRe1y0bZk8
 oqyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796028570; x=1796633370;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/zAPC0zSqBTmbiz56oVLzcRqKIgmCLXkk/5dVIh7YdA=;
 b=CwBhb6VG65mqfBWoVYqGxeyLNv9TrkVSK0CxYox7jRRahiLI1GLvIPIYDPAoMmiXap
 YnjZGGlTsnjVtlPFzNdnTle/S956ciOkOQBDg/3XOljYpAQsHCZhQcugHaElhcNoVDzh
 LiWVDdSQjB7GgcX4aq5zLAw3AR0R+RWYTJ0fHg+J76mdaRXA/JJ+mShP0ED+w8nroZfz
 ghI8gLrkLCokszHyVK0Cp4QGzrH07jnIpmJSCdc21+yTpf6KlSZQAtBYCjzu7OnWMywp
 9AWdz4YjjR/bMIwYwKtKpzylX8fKYhcb5IUxoQyJotlMCs3ubeGtZz1NzAU1EKUwUrj8
 sZ1Q==
X-Forwarded-Encrypted: i=1;
 AL+hErF5XY6yiqaNuh38sIpA0x56wxAiIQUBiGQhu4B3IjXbVVDDOvfsRnM2Q1Yoz2YSA5gxd/vqmIaniL8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+Nrb/J52xMHAYC2BdyTZlCeI8IhFCQdDoeCiihtFPlOZbgDbNe
 JdkvBe7bC5vP7YKrbrjK9CO6usOso9AttKB7rcAto34Z4tEb231aVm3IpqSUqD6fYzxii/oU18d
 D2uE6XUjrYBjyKJQH+AmJvVGGdtdqj4gmas1QS+PR0jUH6SrgMrHJbO0oPxC3okGnp2zFWb0=
X-Gm-Gg: AZFdTZdQJ2UV2pUnQtSVtgazHlpsfe1prrnl//ToYYoBqV61B9SSdWdgvTlOcL5HCdZ
 llq25wO/Io2CmD/B9ApnbZvUS/KVfwIXLX6s/OmxiSi1c3N0CAOnVW3ONGu47YS/drEJoZwi1C9
 7eCeWxYTL4YCiLDLlTV1M8k420LUMs7hQVmPzHeNZeFUkxrQB6xg099djiPtqPFek+TzE8eIHgG
 Sq+D1OsLPDLHjEWL8MdKHNSopqNtFVNqfKsNXclIYA8yl05kqR2gmIbSUzftCeoVT2oB9GY+hXb
 6SAf5bwoGL7/SDYIF9+rqY2e666uf9GXXJlN0yts3C3itC3njfh0lvygC9pqvk09WSXH2+I/lvx
 z1t4Bw6XWSEBe2PAFV+rG9RtT9ZaKYcRCppLiXiDsbx2X1ZYBt/orIJdicP1w6z6blXIfmIY=
X-Received: by 2002:a05:620a:8719:20b0:949:b116:182c with SMTP id
 af79cd13be357-949bab698d9mr5369673185a.6.1796028570093; 
 Mon, 30 Nov 2026 00:49:30 -0800 (PST)
X-Received: by 2002:a05:620a:8719:20b0:949:b116:182c with SMTP id
 af79cd13be357-949bab698d9mr5369670985a.6.1796028569640; 
 Mon, 30 Nov 2026 00:49:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513afc42bbsm1113437866b.61.2026.11.30.00.49.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 00:49:28 -0800 (PST)
Message-ID: <98ac4871-bc81-4261-8d02-62c9677d9362@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:49:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 10/14] drm/msm: tear down only a successfully
 initialised KMS
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Archit Taneja <architt@codeaurora.org>,
 Kalyan Thota <quic_kalyant@quicinc.com>,
 Vinod Polimera <quic_vpolimer@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261127-msm-kms-destroy-fixes-v4-0-242b0a3f8e47@oss.qualcomm.com>
 <20261127-msm-kms-destroy-fixes-v4-10-242b0a3f8e47@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-msm-kms-destroy-fixes-v4-10-242b0a3f8e47@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: DYdxsz-8bAFaeIhHVSOZs6CwqlxyKfZU
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d389a cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=I9VZCSH8xwIcZDvztvsA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfXyvXkgHlfkm5K
 9uQpk3evhh+rEuOJZKNTyltuGSC5ptxLrZlP79ZLE3VyvAL2xQM0SE5GHmN3mRigMUykI4TU0I3
 l30iwONLDm2XWzgFCMM75ORWrm5XWd8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX/OHnUfMgqDDv
 +VemvsVNt59cCtIf9Cl7BO6voBJ6n0xbKPLZaFAVyzvsf8dG94qamiEcQLiv4ZEZcYFjOg2UA30
 wvvGEQ7gxeDDzi1VC62+PQkazU06EVJN6rCbWnawN9/rzSf/lrufWZfuHDdP5jwa52+WsmCxyGS
 f3LnRSj1wjLC4elgwt5za9GSDehRoTLnJFeXu/TlVT91YQY1ZFxLp7T+FkAH2/cvr+JN7a1Mjlr
 3NBst4/bkSI30muDbuKSb2LrmsHyXLq08g3v/Guy6k/omcYimuhMJTIxiLYlqR5KfpfgNZAdl3J
 lls0cU8MxIcY3ZeG3Z1Q0+LmL3vIRbGlU1YKmxVseLLq1w4o6iHMdHnhO3yf8FPPkAS5yJtETjl
 9UBOjdblNmcaG2Kf6zoChVYWb+pzu5APtMIF9GaDnAEOggJ3sPz1vmO4JxSAPQwaszmG4bj+GwN
 q+5GOgdu8bj0WX7NpSw==
X-Proofpoint-GUID: DYdxsz-8bAFaeIhHVSOZs6CwqlxyKfZU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300034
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

On 11/27/26 8:44 PM, Dmitry Baryshkov wrote:
> All the kms drivers now undo their own failures in kms_init() and have
> folded their hardware setup into it.
> 
> Drop ->hw_init(), call ->destroy() only for a KMS which was initialised
> successfully, and remove the flag which let the drivers opt in to that
> one at a time, as well as the handling of a half torn down KMS in
> msm_kms_destroy().
> 
> Assisted-by: LLM
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
