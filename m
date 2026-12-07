Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4058F606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 08:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IDu8KrVp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bpmuK0eM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C00510E24A;
	Mon,  7 Dec 2026 08:03:21 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E11A710E24A
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 08:03:09 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B76jx9M2933073
 for <dri-devel@lists.freedesktop.org>; Mon, 7 Dec 2026 08:03:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 m1BMzezZ1VDboC71jZHWodjijCSh27jA7zHdW4LW0Uc=; b=IDu8KrVpLMpGa9zn
 T9QnGwqbYwFzrcHJX18p3VM/ZDGx9/dcste7YQBsyaGbT7IjF/GgwtEWrC6S5Swh
 woEhw/y1CswkjV0qJLQ22babG1Q56hoEdfnGOm0flBY/2WSII1RdVWlQceVuczun
 usy+iHSKksbdQU2x+lJV8M9NcFchctXEyfrmAh38hmgrOgvuJ9VwXsH6oWYYZ0ck
 /YRMT0nVoePgSYxUErULVEXQWzfzoaAoKw+bcKeJh4cfJwtkODcqwDrJZ7oI4nG0
 bZef9lqyFMgn4QHsYoqj2cMgqbqvmz2B2lTtCG3O04v8RbmioMMCzeUpjCzMO/Ns
 DmLjlw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc6g1s-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 08:03:08 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b4b76a2b95so3854498a91.1
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 00:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796630588; x=1797235388;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=m1BMzezZ1VDboC71jZHWodjijCSh27jA7zHdW4LW0Uc=;
 b=bpmuK0eMNMMWy+m6fPeThF1k+X4+09xdakurR9T9fjLghb83vanMaGnGOq+7NVftXO
 DXq1acxkie4qSRZZE1CrL47+/h7yT/WQyeSilbu5xAgG3dkxeX330tgDHv3YkCBx5QW4
 +ToCySmfo9wjhi/KzPk3aCREVa3ysybEbbpJQ2wtgPI4ax8TSNG0blH42a7nKU0wP8Mw
 xOpOgJLzKe8eX/1wknl60BNejBHYPytlKthQLH/rKs2rHpGXao2O4CT2LtGYqOhoxDFS
 zyfxO6pVtrL3j9igyCtn0LUR0aD+hsGHNZeOyAciLXyhdQUxsOt4pIwqsHVQUKllgGba
 +TOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796630588; x=1797235388;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=m1BMzezZ1VDboC71jZHWodjijCSh27jA7zHdW4LW0Uc=;
 b=ux1M7jTRbKxd4EwZwj2774NJ25ThCCLKFojvym51cBBMo4mlfJOYTlgy7IwGkVxQgH
 tzhpQfQKzrqcgoma9+xzKmUiZhDA4ubfmVmvCeeRKQ8TD2LA2ODkKVUhHlLYmgzTFrAi
 Fig8dQAJPf6oLr5QOVsMKolnlq4+z/LQrWsHdphtArKZLkP9nHgy35VAOQ+k5sa/kcML
 UZaw/WHcF2zdBLqcZAg0nrYh5tNU/jZ8l2pS8OKE/Ma9N/tOvQzsZQBG0XdvqfXtHzoX
 tGW6Ww+FuSx0zk8BTW7L/KTGxfwGqiyJiQ/0RCNiepV20//POFKlaYZjRsAhm2TDWVWD
 AeOg==
X-Gm-Message-State: AB4q+uFRapvVOftE/2UjfuB7GSI8F6cpgJIk/3ODG8mQjKII52bjTqv5
 ckN2D1rVXq2loOgyCJhlpQE8hbeovFIlXRajftAx7uVb12ES68Sd7Zoi2Sq09hEG7M7YEhzvJNt
 ZCF7qD1kq0rJDfB+pTJr1Dt2E/jTZFkd81uKaRVWzGUNop1Pfq83ahE/BSmZuG2DNYPW6XvA=
X-Gm-Gg: AZFdTZdE64+hsOS6nxTqNFPSYyHjE1CO5/4CtQBT5uLvJh274THIhPbOjBJPLTKQsZ+
 59EZMH9N3vESHvzGtY+fo4ElcGGzMlJ/lFbQ1ntFiPDhAygwZVseRtZZwGqC/2XH9piijsPmzjP
 Tm50RwDuSG7hxw6zNfMpoDxUTv80UQ+DC1/eT8ZpvqmxfgGR01bHroWEKzxHYEX2OjWCoDVP10e
 8fbQPey/K0cD9mYjgcZjqSC4RG1o8KOP1uIiLR6DZqhIwXAFBREdylhOM6LgcLK9XUpl5PoOY3q
 drgERD9MWuUKhTzb/GT6Tqq+zatQakicA5s0k7YR9WpNJKdvOSFThHcOgcG+uy2OuJxhiGw9ibS
 6VmT/GzVGmd0g4Jgaox0ohjaq9SB4/eVBoeJPc/dDcwnXSQU1kmlqyAeaxg/mMUqECNUClWmfo3
 fph7JP96Zxuo1kor5neiywXllAN7I+H3dE/Q==
X-Received: by 2002:a17:90b:590f:b0:3b3:b6c3:ff5b with SMTP id
 98e67ed59e1d1-3b5e067ebfamr8873800a91.36.1796630587775; 
 Mon, 07 Dec 2026 00:03:07 -0800 (PST)
X-Received: by 2002:a17:90b:590f:b0:3b3:b6c3:ff5b with SMTP id
 98e67ed59e1d1-3b5e067ebfamr8873781a91.36.1796630587221; 
 Mon, 07 Dec 2026 00:03:07 -0800 (PST)
Received: from [192.168.2.85] (mx-ll-171.5.52-41.dynamic.3bb.co.th.
 [171.5.52.41]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d911casm21764002a91.15.2026.12.07.00.03.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 00:03:06 -0800 (PST)
Message-ID: <36af6e5e-05c8-4d4b-a605-4f24e0b44326@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:03:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/8] dt-bindings: display/msm: hdmi: Add Eliza HDMI TX
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-1-844fad3d958d@oss.qualcomm.com>
 <sashiko-outbox-253335@kernel.org>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-253335@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX7gw/Rx4oih9e
 9O4j+u0XUYt5V3Oy2tcvVjBkP5Kz+T8BNpJ5b5bMHyJrdKnm4TBl6o7fZIejNhUCTv+3NiMm+ja
 y8r54ZLbnlsBSbzv10kEQjz/1k3sZFQ=
X-Proofpoint-ORIG-GUID: ciaQQTQVAaknD4jrjorI1Wo6rKdy4MPS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX5ITLlRYTzMqN
 PQd4zkIKJjSD+nW8nUmlceAAm/WAkJwb7HyP5r9sWplHb3L71SLImnKmR3sYonbZpm345t74/zW
 IWDYRy+soKBgW5rVsFy6d/bOCmpSuNE93wc5imavgRhPAHJ1cEl04GFtsGHNVl+42areBtBcXlM
 /q7MJKP9lYfFAi83ob8SzosqTZtxSwIHE2qv7j8cmip+ncFWshkVKT28uEFPeR4tXJBh71cmGqS
 TmK8dhh+oc6GDe1eN2pvllurVh0Y3WWlPorUnfJDdVmkvZsAi5vEj04nW7upfqI4fONpOZcxkEN
 AahNpjHIvCauihxrkZZ2gNH9gaDs04uhhkb9DsyUUPAN9ocMhC8xHuXiLfZWlhVxdCaUTS2NnuB
 MKg5S3eLEg4LYcbADT9x8r8GMukuN2eEsFtmUvlKvOeaPVIIT7MClL4z1M+ZdnmUvBRuSx8AO6Y
 7uDoS0RI/s0Qazpc54A==
X-Proofpoint-GUID: ciaQQTQVAaknD4jrjorI1Wo6rKdy4MPS
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b16683c cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EgrYWVfEfLk4fcDcKN0A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07/12/2026 06:18, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] dt-bindings: display/msm: non-canonical property order in HDMI
>   binding

ack

> - [Low] dt-bindings: display/msm: incomplete HDMI graph and style issues
>   in example

ack

> - [Low] dt-bindings: display/msm: commit message omits HDMI PHY and
>   OPP/PD changes

PHY is not part of TX.


Best regards,
Krzysztof
