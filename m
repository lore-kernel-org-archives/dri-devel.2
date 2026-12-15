Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09168606A321
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRArzLP8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LI5Pxzyz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F5FF10FFFC;
	Tue, 15 Dec 2026 15:09:57 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C68A111200D
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:09:45 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD15RX3191582
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:09:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 lapq2Y7XwpB1mVjYSDRMePs/fjRH1necAe1tv1Lk9kU=; b=nRArzLP8m2kms6WM
 Ej3vfZKwwKxqOursklTz8K3wOaIOnvvHG6o9G0sloxjsOOiyzbonisxdP6CEEqn4
 kfu+5DjxT9Pe7BrqC/wKoKX0iNEyoaUQiTEYwLWgZmgALF40WGizcDv7gnaIj0du
 E83R01X3aXBzlaKrom2eGT+OU6uqn5X85nyXNAyZHmYK24ryypK2qsy690S4LyDe
 KO74UkDT+5OZZ1De6aeRJdGtCMCIbPwxmH0Kk19Yloyh6U09GXfNBSI05u1U0icp
 y5RnhoS4bdBlbyxSEb+Eac0Coha4sOuWnpxKP3EgZA9iS3zFChptQNtwuouKMC6t
 hRPGaw==
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com
 [209.85.160.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e20ym-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:09:45 +0000 (GMT)
Received: by mail-oa1-f69.google.com with SMTP id
 586e51a60fabf-44d06d17d80so90208fac.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797347384; x=1797952184;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=lapq2Y7XwpB1mVjYSDRMePs/fjRH1necAe1tv1Lk9kU=;
 b=LI5PxzyzG7i/eHhWtMaMc1cANi75IrSF2GhMXvebS3Wotre/GzJRr0cdlFiUkRgORU
 pUI4cmQG3ZZ/isdrC55oBrR6wBbP2YGYfDzWX2/WwjgON6cm1o/0sFWAsqRikXSgdHLy
 iH5Jj1/DYcLPi/E67JTnqJcu2lRxCfnsrYqcjLRsvBRogK4xLQQ0IBVbBu27+IkhoHzK
 aIQjKrJ7eU9hW+Zfu5X6MUERYN5KJGCOxlR35Kp6M7Bw3EuGr79XbMRbUKGeDn1qf5zp
 nQK9oPyRLg239dG9zy8fF97BnkBuXzfXp2SVf1v7xgs/pd1riEJFTOlkpTFteGAT+ZQO
 /4PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797347384; x=1797952184;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lapq2Y7XwpB1mVjYSDRMePs/fjRH1necAe1tv1Lk9kU=;
 b=ez3y98ANPhtg5l9AZjUzSLtcodVi3rFAUbVOSycoYWdfschmrUwO5ypX66tIwohDqP
 eWs5S1b8mmnCvHjIdt9IY8+x6JUP6d4slDTHNkKDoi5/6r0ej2A9K2cUL/0Wu6mHvE3I
 Kegx3fEWJeQ0X+tD0IjjoWriMFjdkIcNNOjHLwqz3+t06G/0NjwytQK14fRMhsj7nQrw
 VSF3fvD71UcKfvJBuyrQYXGHbGbu2qtVowJ3s7OlFd0R6WtANSZ8J6cK5ZgDtf4Sl10j
 uMao5dJY4IGJwKr1ogvqYCAV1f+rBC7gLZduFFimgRtruIRf68dE3e3Mf7ooTP+lBRR0
 wLeA==
X-Forwarded-Encrypted: i=1;
 AL+hErEhqR6gj8avUX5DHITgYhA4zFJDAkUXlhg3jxAv7bv6tVv30dgOE30N85n53x4vMflhUO+WVGVpFOY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE/7Y2gotBqQR67/95kiOT6qkmp96cybO+9mNzRaetjI0VtLK30
 ib4X6dhg6pM811D/+xKZpdqLb5JRB5IQiL5mmDQq+xpAMIChMDyA097x9StmTkR2QSz7M42hHEB
 XHBy/S8L34kdmER3wAjbIMUpdTu/uNelNOG4ccmOcqN4qd0KjBiWYKOUAku0SHPPMjgA2PBE=
X-Gm-Gg: AZFdTZd3vjYXBoeWlmRM3I8bvvld2vrP5bsCsJWPsq7YdIr2qCImxWk2F3Ids/zDb1y
 4OAqRYNjLwPYjeUKomi1tz3TT3IasnJupa//BThzL27lH1MB6Vyxsp2oHMBuxq9mWk63BYaIwvb
 V9HHbtU9vCZKUD/7KsRQAeoDvNEROuOqVEYnAcLqIWWfC4IUgwhY28PYDN8+Zm/W1OVYasIKJLf
 +a03TaYTQB1KOBbs5p4X70itcdUbEs7WFoPQAHpR67HWxis8si59h2yb0gJ+oLGPJrrjTALnE2w
 FnNfCeW50fyvY+8PJNwzSR3OfMOh3clPGvAwwKQVc0cC73wF9dTQBUtZTAt6fzROGbglrtKgA8n
 BDSrPCGS3D1eafGoY/zXhoWmDnBfmU6tr6WAnkTTG0ooBLD8S/sLyfaTJdbR+fJgoMtmCSlk=
X-Received: by 2002:a05:6820:c2cd:20b0:71a:ed80:f0 with SMTP id
 006d021491bc7-71dfa12f405mr1954019eaf.2.1797347384337; 
 Tue, 15 Dec 2026 07:09:44 -0800 (PST)
X-Received: by 2002:a05:6820:c2cd:20b0:71a:ed80:f0 with SMTP id
 006d021491bc7-71dfa12f405mr1953963eaf.2.1797347383850; 
 Tue, 15 Dec 2026 07:09:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56578943f5sm68264666b.63.2026.12.15.07.09.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 07:09:43 -0800 (PST)
Message-ID: <17f843ab-3a85-4cd0-80e4-fc117c676014@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:09:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 08/17] drm/msm/a8xx: Enable CLX feature on A845
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Taniya Das <taniya.das@oss.qualcomm.com>,
 Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-8-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-8-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXzc4k277K2NHY
 F6K5tjlrup5vsdmHK1iPkRUQm5JGs3p1qMIdsXYvD5TBcncQB1GkxVrjplMbZYzYQI/fb45wuMK
 w3HK7DsUc6RVSKrhaiEanHPkIJdzKi0=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b215839 cx=c_pps
 a=zPxD6eHSjdtQ/OcAcrOFGw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=Eal5563yRDCgSl6DJigA:9 a=QEXdDO2ut3YA:10
 a=y8BKWJGFn5sdPF1Y92-H:22
X-Proofpoint-ORIG-GUID: WxocrhbbtUe4dZlFtGiKLJSzISYjdfGr
X-Proofpoint-GUID: WxocrhbbtUe4dZlFtGiKLJSzISYjdfGr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXw2PLWKraCEPh
 n8Tt+ezWht0Xtxd89ALeWKFUW5LE6ZbtJNtrZqa/JMwCvb/44PY+bTt0J9tgf7cjpnXer6YsT79
 u6ZZTznM8SJTHlb2jRvMl+d6uoir0SYdcfvQK0Qj7cdzznei+V2mGem+UAfgOWhSwdyOsYrep7Q
 t0sHY1bHPa2UKpZgajZwX4Psn6Hl+QTzragPZGGP7MxC5KROPE3DIS7e/YFCjg4eru6vRAyamcs
 1YRRlKHEX8Oy+dxx2kw97x6TnydCZXKlk67/vhxSJfaqtnb+b2VqvthanpXmJ13Hd/5LT2gEg90
 I6zy7YSzt6axBnX64aFxL+wMNyFwPgvR3wVDimR8rhayc3WLb9dn+3uSsxU0RoclWmqXAXziAUe
 ZV8wSYZPFSJKYX/A9YFUGn6+n+8ZP4p137HXS8eT6kdC/PO6E7QwEmqErxVkDhb1lzhvIPdla5d
 aOIgkSoyFfKbptPIuog==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> Add the A845 CLX domain table and the IFF/PCLX limits table to the
> catalog. With the HFI plumbing in place, this enables the Current Limit
> Extension (CLX) feature on Adreno 845.
> 
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

same as p7

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
