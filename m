Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76133606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bSiiIBQb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FTWI4Eds
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEFDF10E0EE;
	Tue,  1 Dec 2026 10:02:17 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB6D310E0EE
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 10:02:06 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B16nUYW1232527
 for <dri-devel@lists.freedesktop.org>; Tue, 1 Dec 2026 10:02:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 xtl0dexmjfIZw7nj7uA5tvGjjUSxQ20Bzi4NREtSAmk=; b=bSiiIBQbEOxmDQ0b
 mmuJ3UmnFSIt8bcNJJijFi2+s3p1WRnZyp44gVnSXFsfei5RWO1fG/GepctOh4RI
 fuhs72k2jtsXAXnKIaGd9Bbp3x8wO/4lbCtHLzVSnWJxNh5xZFnUNcnryJ+EV7iR
 UylQWArVcaRMUG9i4tPyn39pRXINJPzFTpeyE7wNumaFqOfwsPj2+GkC44caQCYP
 Dz5ycqSpwXWPFBr+tFf6dQdcOFF1RCts4ru1jiXpIW+AAC8YStDyrxqfn2JGLEcQ
 XOHNmNPdf2wFCJ/kCCMnZEGOYBl0ckGZK7SeIVn5DKmslBLAZ1hj788NYuvARToZ
 D3erBg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadgtey-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 10:02:06 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f053f95aadso103691795ad.2
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 02:02:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796119324; x=1796724124;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=xtl0dexmjfIZw7nj7uA5tvGjjUSxQ20Bzi4NREtSAmk=;
 b=FTWI4EdsJxyT2f6ROvKStXrbZ3+tz+rtC/7KDNsOnGiiz5oKP89LwxLVBo9/OC/fHd
 skDLLUyP1gtPtH9dzeEf411jBncWBd8Jcc36oH2hj/gAC51R9U+6vUZBeDZIHePNLH2R
 C+Iku0Vtymqw5SLltlSojzcxsJpvEzumXrF900HySTLaCmfE1q5a1xppNtp5qDDxfzSm
 evMegZPdLd2FBpTQ8+ahSMFEdrvZCooQQ/l92nTV6ET8ftVYAkFtWHmnAZOlOnpX3ntE
 +r/l/reCRC1Vk2NUZ64Imoy1RRDyUoIMKPhuVKAajeK6nasPgMOj91TqMyMTwXvRvt8j
 9TMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796119324; x=1796724124;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xtl0dexmjfIZw7nj7uA5tvGjjUSxQ20Bzi4NREtSAmk=;
 b=hEtbuWDQx6P4i1BpvVIBUgy5gQapTHb/WGRIIwLqYWdOvINxVnD+xBy2RqS0wFcM5F
 xUnF21KRDg2z07F7ONzkr+9dtwQd3PCnO6RGybMuwnP22CpBMpEt84uTF3IChpNt1sOr
 bYhjE8s4uE/wNwxQBkIZl0owBmevXuofAWPF5LvSDUhTYwVoufSFffbTJcKWRWjQEigP
 uZQOcsdv6Vtcj3TtCPkofXwjFo14Y0ndSrHKb2mjF6pRXEg+lVT1zGwWLQCYDU9Zgv5f
 gMRDWqHH+415/sQkBWvMtSKuD6ueNMkpZtzlvqpLEXdaPOTsrkM7U1pTm+cxaL77RBhk
 2blA==
X-Forwarded-Encrypted: i=1;
 AL+hErGbvqyABHbXiQ/YY5reCXHASBGtRQPugOP7LNSxt1J6k2UX999tFZZqqMBj3i+/zgu5w5j5vEdStOU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9dviyyJxlw7fjlX6FW+qe+BmLFqeuaCB0cnOEFvUYKFG5pMBn8
 Gbyux9HC2JLDNixGfA5V2eY6LO1GIaoADqCQwBrHTAkmTyfl6NAgga0mLj0d1jm1nWTgNK2MgCE
 PKhq8qXXh/6o3ADR55kU7gunp8uLKgdMNiUYGsveiB515AzOlwGDiRw1ucdwwExgai3lkASMopE
 X99CA=
X-Gm-Gg: AZFdTZcBDk5nJkeSnBl045KmKhOay+N2Ihpys0AnuEHP/KlA1owzJr2Vw3xQ5DA9rJI
 QH1gy0MUZfxQ/8upOUsWQ3Kmy52JBKIG70BsIosMRMwXXBKZ2naUe/ZC76QizTQca27ykh0OleK
 ywR/Ba7wuHyp1iCDmVXa5ceNf7yu1jKK53DNfNsSi+k0YBbBgyCQiNyrvpjwduFii+L7CUUXLhX
 ujOoXnleFrtmMMarMNYaF1fZJmg8ZMRZokoZ+E2oPwQz3Tn39d+qmMfFZiBfYbaMZPcHmcUZVYo
 8gXNylSpSoK6LPZSA3yEILPeIN2sJuwIAo4M3G4qBtwVs74aTcpm5jIzUSDuaOiDNumuRtMyHwC
 xQlhaDijYA6t3HmtErlLa2ZUf7UoWwlt6poZih8wvgvqvshDEtZBCeqlK3r4eeisg4K5PUpUqpi
 IO
X-Received: by 2002:a17:903:1a06:b0:2e9:8202:5083 with SMTP id
 d9443c01a7336-2f03f181800mr331424625ad.55.1796119324571; 
 Tue, 01 Dec 2026 02:02:04 -0800 (PST)
X-Received: by 2002:a17:903:1a06:b0:2e9:8202:5083 with SMTP id
 d9443c01a7336-2f03f181800mr331424325ad.55.1796119324099; 
 Tue, 01 Dec 2026 02:02:04 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f051a566f7sm169953575ad.41.2026.12.01.02.02.00
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 02:02:03 -0800 (PST)
Message-ID: <0fc5f49a-963e-4083-bd55-1544feb4334f@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:31:58 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] dt-bindings: misc: qcom,fastrpc: Add adsp1 and adsp2
 labels
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
 Srinivas Kandagatla <srini@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201090219.414376-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261201090219.414376-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: jIbm_c39scFEWDMPjdGqx5omTHkug4O0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOSBTYWx0ZWRfXzV1IApLz6tuJ
 gVFyJpJyJB9XNuRZ0Bskpdhm68YTN1ya22eOGzT7DaeMz3ey/j6+H9+Blcdanh8kgIiS7H5bFE6
 TN4yREABRwRrJT3/VQx4DVqC3B0F7PPHYzeY8Nl5gwaPDZmHI45SJ6ehbXXYTeIj/bPG3u+x/sI
 iwZp6XA2U9djq7TlLp4rs7YmpP8bn/sIe0ui0/j8QcIMSdHF1mz1tqvXSaCQUJe0hyoJa4R+Deg
 McjLHQ0ngQw7ueVNgQ2dmJRSnGL1LfOi60+kOW6fzn/W+AspHZtsXIuVQEWvaQ9ppmzqqNXBz1A
 46XBzBk5WDuItBq98mfgbGWPHlkFUxtrqJsu+hKhRrlAh+2qW3fr3IBqNjVtdIzad3C9P7dwnP7
 sWykfc6Y7Vwt9Jr+jqmhaI+yo/ywA7wBbyI8S0qGIq57J/b57g+YdQ1yCbh3vZZGqjosQSgqcCc
 MDv7rfIrNpWvXJfzK8g==
X-Proofpoint-ORIG-GUID: jIbm_c39scFEWDMPjdGqx5omTHkug4O0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOSBTYWx0ZWRfX8CLkdVxqIPrm
 YHlEgQBVvO0ycSXWKgN6ztOoRHawYr0zeeWF6dId7r8vhIWrYFZl7uJsjCWsg2k4SILwCaIvDDv
 gM/VFINQ+v0ZoGCAkYA0wX3X364tmIU=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0e9b1e cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=jadRUFQIl0nd7cZS4csA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010039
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01-12-2026 14:32, Shawn Guo wrote:
> Nord has three ADSP instances. Add labels for adsp1 and adsp2.
> 
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
