Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 360CC606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 08:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n9DkmZXU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RIlxoxAv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8BA0910F04C;
	Mon,  7 Dec 2026 08:08:46 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2990410E3B5
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 08:08:35 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B76jvIK1026190
 for <dri-devel@lists.freedesktop.org>; Mon, 7 Dec 2026 08:08:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Dl6MEoiGySrs0Ho43SkgwKAOKm9j6rG84ibxC3rgsBE=; b=n9DkmZXUihHC4mYV
 w5l+xE86MEuuAK6ps8hGXii7Sa0nWVxK96tyYvTeSrbXUMylceO2j+RlxK43bLmt
 1eYzGKMuhFtaeqHf/C0/sMZW9UEEPckjaowILYqlbih9Rhjgf1LuUFi6qEHhZ/qj
 psQoxui/snhvu+iQGjmt0IeomqbkpgXoYDfA1vbyPMq07Vr4PGP5GoByXSKGisj7
 YE8T3I7nooWC969ZMtqa3t1CNXwt4A/oazaJpEZ84xn37UCgJfRrP9xTMsObgzgT
 Yv6XdwvLv2y1JPMvJYRIeYUpR904a6ZwltS8evqb/wgiGDZLeAr7Yd+ABz2za5QB
 QpuMVw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshpbe3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 08:08:34 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8d3a6306dadso1898306b3a.3
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 00:08:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796630914; x=1797235714;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Dl6MEoiGySrs0Ho43SkgwKAOKm9j6rG84ibxC3rgsBE=;
 b=RIlxoxAvWi2d5hy7XL1K4dV6bAumo5sdO22UUXrjogGu0z30h3pZ3GNaCsQKSCDGp3
 vKFTxYOxHQZIDDJyTT0HYoKdBaAnIjf943DAis6dEnLytKC0ABHvoEiYUpVwHAZ28cDV
 oB2iB4kcidLAzN+VFsPzghVmmYK0hI8BgNNAOm4tbVc7Eg6E/nMiGx+5qvWxdVzXh3WB
 t+NIdHU9q3fXYWK98k37KhaIqWQOjFTQrok27pziXn4fK35abDZZzpLNx0UqCJhRGCKa
 z84s8YhJra8I+Xgf7VBxRrbGNayCuocF2Slq6W9ZLiobQY3gjNXj+qXiuHakRc0Y4fD2
 6Ekg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796630914; x=1797235714;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Dl6MEoiGySrs0Ho43SkgwKAOKm9j6rG84ibxC3rgsBE=;
 b=2bg1+thulhiGm9y/c0p8IYG6TVnyaJIu58XWfnvqyJq5rgDjHyQ3RhrnbBhafVHWWG
 ZKvzI+u2eoORjK4a3ZughEspv384DStDKb6+qei8eCj3srNd7xfsZsxheHH2mfjyYbQA
 kxFRvcHlBxu03P7Fi5wUo0XkHGyaoo4oulffnfYqVXClaPCcmvi62qW7bbcT60na1ufl
 erp30IkxdJ7Hq7P5HjiKIRouXkgNIMHbjxaK+wkp54sY3lwTUXV6xKKJULJMNMxKvjnX
 9wpQnHIykrzLGMS/lA7NY3S5SlPZSaPv5Crlrefbx+njSKCMgV21NofKCjNzF6r87fSs
 Fzaw==
X-Gm-Message-State: AB4q+uFjKwP9+Y2cqTP/l0NolODV3jmwdPmT190LHT9PyJQ3XKGbkmtO
 YFLmfcl01dYJLEqxpk39bpnYnqOlznt5LdSyRSzmFfAZ/LQEozo82rQekNRbwXp4qhz4RDpNtvj
 XxwyGFF97Em5NbgPlmCJYZkb8xBzotFmaVe8nUuWpavHJ0cIEA7r2clrNEWp64NCP7LsfJtk=
X-Gm-Gg: AZFdTZernYA8KhR0BZBKdbuLBWf+/17HitheIdmhL5AW2dx2bq/DMm1FeGq7ar2F0XF
 UxW0aZ+KWs7XPrLqKCx8iHBW2wJQfAQWtJvVXs/OW5Er7aaJMjJHL7EVH22eNUhTecRODCc2J4y
 4UNPK0tE1/p1zc4Yk/x3N7lLgRur8Lp9jNxBiN8JMmUKkk7PYvubYFzTlq+dQg9hWG/7Yj0X6o+
 aE1CWRVziGzygceofKfPGTsnKbgcdIv8k3mZ88ajteQGtJ5v8nPAZzyH33BdTI/OGCMEX0SoIRE
 r0aUOIml4UZ36CSZqrW5QJ4vlovq/iU0IyepLrYwsS2rmU+Xlgnz3WRiQdPokhF1Cjn+Bhz/WaE
 Pcdam1u7wQskpUwIAaHxYqHB6oW7torSYoStJ6uzOZ6KtXLWDkHX5fmsrGUOdZLMIs/tkdzWJCf
 BhSdoayYGXplFQvi8E8/LiWDNyzFConipcoA==
X-Received: by 2002:a17:903:8cc:b0:2f0:e841:2e62 with SMTP id
 d9443c01a7336-2f1ba219ce2mr102631855ad.56.1796630913831; 
 Mon, 07 Dec 2026 00:08:33 -0800 (PST)
X-Received: by 2002:a17:903:8cc:b0:2f0:e841:2e62 with SMTP id
 d9443c01a7336-2f1ba219ce2mr102631685ad.56.1796630913401; 
 Mon, 07 Dec 2026 00:08:33 -0800 (PST)
Received: from [192.168.2.85] (mx-ll-171.5.52-41.dynamic.3bb.co.th.
 [171.5.52.41]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b79427c8sm45440665ad.56.2026.12.07.00.08.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 00:08:33 -0800 (PST)
Message-ID: <ad5c6f48-b1d0-484a-be7d-1414c97ae6f4@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:08:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/8] dt-bindings: display/msm: eliza-hdmi-phy: Add
 Eliza HDMI PHY
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-2-844fad3d958d@oss.qualcomm.com>
 <sashiko-outbox-253329@kernel.org>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-253329@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfX99itKtGgisnY
 WlwwQYO5N9xq3CaGZEOOJsbqF1BYU96x2RUeUS7dc3aF25uEMfhaGA2hm3dcnKRxIK7cvcBNyGX
 VH2fo3Hu/86y8iGJwReryUR3ZzLanAI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfX49757jCo/7HV
 FYtZddOKSy8iBC9V+aDM0h9LanyctFZqvCKELJwhoGzb8xWEPa4XFfhzQ+4z3ctm3bk4Ccapv+Z
 D9VWo89sFRljBJTwV+1UokLHla07dYWxOxmZwlqMJ1O50zWxWuasnJ4oys9Uo+EK5rzYPvaetWP
 II3g8OnfxKd4PLQHjnw3rXgvSAg7/INZS3/aWMfqz+fUrajBjglK+Ssfybh2dTPtb7UtroUqecc
 ySQoPiYVY6FbLJnGkT4BZKr1I7/W/eZBrCj6RFAi/c7u6ixFByunZIw+q7kA2oOqM3vmqlel2kt
 k/PQVHuL8Sguafw0gHzmlIBQMVOjipskocXSxUCRYOazryjQypp1zzWvBHKwjzjX99vBLzYpgzC
 X6pJmbQ5NliKTOy1FKNIG0qv11djxVwHP/MP/cMpnO3f6RX4X7o2QYC7IgDYr/F5RzkCYnzE+rr
 CKI82GnMVdqq6S83FFQ==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b166982 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=2i8_vcDzwtLybd9NXN0A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: Aq5SIhZA6dNt6ThDepX-VoKMaBHRfIC4
X-Proofpoint-GUID: Aq5SIhZA6dNt6ThDepX-VoKMaBHRfIC4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070022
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

On 07/12/2026 06:13, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] dt-bindings: phy: commit subject prefix display/msm mismatches
>   binding path
> - [Low] dt-bindings: phy: inconsistent property ordering across schema
>   sections
> - [Low] dt-bindings: phy: outdated maintainer email address for Rob
>   Clark
> --

ack


Best regards,
Krzysztof
