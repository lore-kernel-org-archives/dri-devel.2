Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D93FD606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 09:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JimAC5mv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=am+eLI8C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 022AC10F0A5;
	Mon,  7 Dec 2026 09:04:20 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 896AF10F0A5
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 09:04:08 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B791PWf4066785
 for <dri-devel@lists.freedesktop.org>; Mon, 7 Dec 2026 09:04:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 4BZ327qa83s6YxXg5GNKsh0vQjxo2CpkAP90Mtshd6E=; b=JimAC5mvZssZBp9I
 YRnr7BwUYY+uDyFS0wB/m5ulvhQfocPCEXjx22lZ4mPXvCAbJao65Yg2RVGfF0vU
 MtqpRfZP8icje9fbacFofjzQ1EhAir3ZyO3LHmBAaJsi9tkh/bs+MUFQxbinJif3
 XPNq1Z+2OntsDh3KxSK4JM8ruD4D5SSHOmGBSMjnV6vzO+MTCmE682J9xHY5mJCA
 JG5EKyYOeya/kQUuvZPkGbCrCqH32L5eR8EICck0GuLuieICPFCBtObO/OFpKhSg
 vHxjfbLZfMWu4K6idJ2bqaBWnReo9FWr3xh5CvBgvojXiaDnPNQ23tn7d2iy+prC
 lggBQw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8g0cd-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 09:04:07 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55b9c41fc3cso5983501cf.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 01:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796634246; x=1797239046;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4BZ327qa83s6YxXg5GNKsh0vQjxo2CpkAP90Mtshd6E=;
 b=am+eLI8CHbtNPzz+e2Cj5RF36rvOYc/lrYrPopavwWZIqYfqtR6oBjUjXa9BxoZJPM
 bKsP3/IwsPCy2ej5MPmUEKAGlTMTdcXtDSs2epAPAnTJpA5+UBnwiPzJ0xHpnNFfhdvp
 zh3EIX53XeJE647b0sI0qSdPcsMvwKFHQFafqnkerF5P7lCf1V2l1nGDBBtlqlwKCT9l
 Cemc50XfOViNQHCPD2s/VERn2NAXzO9MyQBiBa0vN39sqd/6bPQqycURg21xNYfqthcD
 8LX+0/gCudzCzvnZmUcc8/WzuaQwWKwZz1d/msG9ZmYgA3LrVph//4pWVwMiZZpbSUhn
 TnKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796634246; x=1797239046;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4BZ327qa83s6YxXg5GNKsh0vQjxo2CpkAP90Mtshd6E=;
 b=pcKHZGvKKRyvLaKmWj0KyIf4y8Y4kGyTCswtOhQ+56CZFJ31Pz6GkgPR6vzd/K+0aB
 1pVKULeqP85DQviRxFhTn2j0dhqhbRB7hctdH7//WP1v3JMaTkAOxHUyZEDV+3v+oAEO
 gWRsgDRxQ9ec8xW0+AknNPhxb03FVWCCQ5y6l2vTQMIT0sHaraARZVhGbICkRcDX17C0
 K/CG6YXEbglz/95bl2SxaGW0LDfNVK1HBPSWoBAv0BUfryFNlCKxMv1CpZtJ/8LOzffs
 A/J+0SWD/tWqijJLWjGTv3TJxna0A5XkMra2tLfP2QCvzYZt/Vy8FYrm1NWp30UFl3et
 ZC4A==
X-Forwarded-Encrypted: i=1;
 AL+hErFu1R04cFE24zsEqBSoCxpOhBgZaicxY5wUUQKNVNn5bDFd7zOv13Sqxm9b8NL2uCn/kG+vm577IyU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+WgLc4xiU5kkMmGOtXoJMENieNxG4CnxqeD8PvVIUScz3rsqrL
 I9XU0QtV0On9m1JSD8rvfA4aBzjujeIoP5OK1pyxW2fdkoQckQu8Hpv58RU88y+wblXtgAvYDcg
 S0AbUCTEE/RTmbI9inK+BgG9It9YXV+qgkV8JKuOhd0D0qcOTJ2t3Kx1Un1b+ib9zT2+I36c=
X-Gm-Gg: AZFdTZfW20uHmKXdWfsqef6Ct5Z7/R6/SpNaBt4a8HJ2RZv9PQFQTtbGP2BBdng+B8f
 KNdgVs9FvZCnMgplprVUddJtSWaKbicfG06AP1HqDHXS/K2lnG8U6ii5DiobEsxg3vMd8U+N6fD
 b3bO0haSR5safVp+vXv2+viK9XeSntlmdbgg3wLujBUxkdZcRAXq7Kz8HG4lmzPwE5jwGCwN83W
 LiyNTx3I/KXBOi+GDQ3AEHP59/e3J9GkSCvbALDfz1Mm5+8t739QNLePOuYYVqgiVNMyT+5lrn/
 26e1OqECZUZkIqGHts4DRmL+Y/tR05HZilFUfEkRxqLtTHCBcDONOPL90AXy4C0uayeQEXjR3lN
 ONsAYiXINyIkczhnEqMtJhIF772POqgnHk1nI2uVVaO/I41tYoM6YJqLw6iYgVEa4OZhp5A==
X-Received: by 2002:a05:622a:7614:b0:55c:2657:9cb8 with SMTP id
 d75a77b69052e-55e46508cdfmr115428281cf.5.1796634246582; 
 Mon, 07 Dec 2026 01:04:06 -0800 (PST)
X-Received: by 2002:a05:622a:7614:b0:55c:2657:9cb8 with SMTP id
 d75a77b69052e-55e46508cdfmr115427971cf.5.1796634246168; 
 Mon, 07 Dec 2026 01:04:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c525b64bf15sm407322366b.75.2026.12.07.01.04.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 01:04:05 -0800 (PST)
Message-ID: <20b83406-51b6-4c83-b3ea-325c6aca0f81@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:04:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] drm/msm: Add an helper to trigger recovery
To: Anna Maniscalco <anna.maniscalco2000@gmail.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261205-preemption_aware_hangcheck-v4-0-1df0153b07c2@gmail.com>
 <20261205-preemption_aware_hangcheck-v4-1-1df0153b07c2@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205-preemption_aware_hangcheck-v4-1-1df0153b07c2@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNSBTYWx0ZWRfX7vwE/jWtazcg
 4u1TJpVpEAsvJvVXBMM6tFnaVONxtj06jxI5Yw/Qh80oFZEI7+UZ8AgOmKBHqqAu7iyBItg7ZMH
 ME6otwmZ1WsNUkoPtSTCKf3fGSLg7BM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNSBTYWx0ZWRfX3iPay/8OgZWh
 8cK/LpipGg+EgwEpiwacrdRDyMRLGh4IRpL0X/X9C+GCRhZiMt2fQ7cMNEe683wbHMfK22ditqi
 gLVCHiN+kyMapMhCs0rXySzhXEMGTbHUxsXBqP4Q4ocBjHf6LutrUAn8GX23ha/XWBk6yON21xB
 oVuvXZcWxzVesKb54K+e0uPsMiq/mVqLLq+2Dz3bRvVgVAVlHDYAlmqm4WBmnFbaICRC1unVoPD
 rfUstvQT2ZooqxVr3ReJicuQSX+M9mpEoLs0etkuHlumz2Ky6R1TFspLox5mDQilnbrBS082goC
 psmMeJ9y7FDULjRiJ65ScX7PLoFZHL3DoKnGl0GImdn5c7ZY6fcFFAQ5SVLFmnoDtCDKK34l6yx
 vQCbWDEUzUuc6Xq9W0omff9C7DkSM1e4CCRIy/xRDZKE6g6sochRnbAIiRXdfEsU4jl1K8lLoHy
 uxtuGQaPzcl+TX1y42A==
X-Proofpoint-GUID: jph8Qg9EVMujRO8bpqxXSXWFgWN-bGjz
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b167687 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=sl4EHQDnAjwbOHLJTqEA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: jph8Qg9EVMujRO8bpqxXSXWFgWN-bGjz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070025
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

On 12/5/26 5:01 PM, Anna Maniscalco wrote:
> Move the code to reset the timer and queue recovery to an helper to make
> a subsequent change cleaner.
> ---

No s-o-b?

Konrad
