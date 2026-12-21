Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED25606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eLY9UU/X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RjJ7dS7Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2331910F387;
	Mon, 21 Dec 2026 09:15:27 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0AD2110F284
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:15:15 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL7p49l2421049
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:15:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 6akUJ5bGNZa5fbrIffI+QB85sjS0738eFDX4SLXW/mc=; b=eLY9UU/XxcCharKn
 NJJCwLUZFNg+zcc0kt6YZukjW7FRklZZFr6E0055By3zGMNFTB+mvH1vxmGJDzox
 53JBBiJdSFmY3LbuaMTH3RqQlwpTie0nsCDdF1QxdegGlOJXQxz+bt4dZa3sE205
 snWe1c13LH4Ymd25wJsNycuvgtJ3LqMSeVDNFWbiJHiqmeVQRw5Ecg2kjwnw6HRU
 MPCy7pbmcHSDC+SEre5W6TBexJvpz0QSCrwHEzBvCzmJ/HQUHGwsir6xMrLZAyEc
 8oHotLqN1JGkrpH+iW+mq5OzZxtZiRDX8n0YbpL+pUZGXYdgmRwutXcN09yzyspB
 to4WMA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jrhqr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:15:14 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-92494a6bb50so1419146d6.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797844514; x=1798449314;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=6akUJ5bGNZa5fbrIffI+QB85sjS0738eFDX4SLXW/mc=;
 b=RjJ7dS7Qtwdf552MQFuSy2ix+WJYf7SLkbouzOAd/+G4FMNAc8Z5lK17oVy0+kVwQJ
 zs5OAMw5Lhby/95oH8v4vz7rYxtd/6wGRNAS3M82cBt4RukCa9cNdaia95PSr+1E6jmW
 awRACXSW/vPjHjfxMDcOw5n+6NmOSb/EJUt49Rnesb4LRHGP+0lF2VqrGSezVR/8lqD8
 UB0c++WIsFV3/lo4i3J6hLcz9b+lJ/jn294T1z6q0rEvu8CjesnHclFngoE9WVU/Ljyi
 3ojRnhsU4BfSnVkBamPv6SgMmjuHgN+k95FRvojGDeTx+Kq42zrr6KV3keaSckxj+o3R
 M6Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844514; x=1798449314;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6akUJ5bGNZa5fbrIffI+QB85sjS0738eFDX4SLXW/mc=;
 b=NWx7WEHTO3BsZ+k1rprYl97AQDnEmCPKR/9ZnUIm4brwMTkwEAfZpBM3PXhZwBqpBi
 WV2qk9NSM0J7suEevqJnwUirCDNUKlWm2WfpWQU+VkBcymyIToBumFUeuICKqeMq7bnn
 cTtX9rf/AX0Xg6sr3H0z/qZvEk//ks+yBsqUrDzCjcJVYGkjmxsSpvnDNXUecXujGyls
 O6BHBckwiUloacW5jBakmR3xgxF/gdag3nM5eu2U0ayjArqhvCgFo/js13sVOSAF7ukN
 pGxV0ST8PxcERnWqLtYockKppNTDhUl+yefYeakkCQgAt4jXxZBsnHfr6YEKxf1t/YgO
 1oqQ==
X-Forwarded-Encrypted: i=1;
 AL+hErERIbpnZmcmx8FB7hSit4xFKnf60Lhkk1eDcAIuxfE0LIxivhSLUfqCvLEisti36B/qK+o5T9pnoF4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEhmPkTX9LR24DjXSglxCQ3XUqQidzVRqRS3swQ//7JFcA6cOPP
 Lz938L/4hy6SfXkFyXqO5ImLNyUFbVyfVQq4/arHOeC7fjh++4L6StgvKjJw34NhFODVWsebLhy
 QbyJYaI4XuX89qaBFHvKrgTaXx6S3Kc/d53eRc7plRnxt9mqkZoKvIS80ly2JRkKSu0dIeCE=
X-Gm-Gg: AZFdTZczf5Rq/PYSaLB1xf1BMu8xW0arMBeVvVjf/Md4cZBneYqoUaU46IHtnl0BTam
 Jr5NNq0ScEqCK8TD5iP3prZt0RAcdgMe0XSwbm7SQw9Bx9MG8bxKj2QprYg3Y9omch0jvMn+Xp7
 dSgkRltYeQrYPdh0f0RqMMHeZLeKzmjYFBYpVIaoFvK/Vx5poeK6x+Gq7xgX4cZ19lQp9Y8TQz5
 9NYs8mT/NiNBJJcmZzn+2KmwiW+ic54UY7xv6rqB8u8lu9vUbIc+tqgcxfM8/hat31XASKHlDp0
 yEcCwjl3/YASn7SNUhT0qmIQXCBKLT/2wH5l4l36VNXtts9sCVw911SYC8GIWteuV52XFMcewQ/
 70DT6xtkV6mVMQcxTgUrIzXjr3vjPzL/j5sIWRDDol46fwgPVL55paZQLuO6F3C2u31lMeCexkM
 DTUasGTg==
X-Received: by 2002:ad4:5f89:0:b0:924:9470:5929 with SMTP id
 6a1803df08f44-92494705a5emr35480326d6.0.1797844513502; 
 Mon, 21 Dec 2026 01:15:13 -0800 (PST)
X-Received: by 2002:ad4:5f89:0:b0:924:9470:5929 with SMTP id
 6a1803df08f44-92494705a5emr35479026d6.0.1797844512725; 
 Mon, 21 Dec 2026 01:15:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d05609ad59sm764591a12.16.2026.12.21.01.15.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 01:15:10 -0800 (PST)
Message-ID: <85434ac2-1f64-4539-a7ba-a1ffee82d2d1@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:15:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 57/70] arm64: dts: qcom: sdm660: use the SDM660 GPU
 bandwidth
To: dmitry.baryshkov@oss.qualcomm.com,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 Jon Hunter <jonathanh@nvidia.com>,
 Romain Gantois <romain.gantois@bootlin.com>,
 Robert Marko <robimarko@gmail.com>,
 Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org,
 Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-57-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-57-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: C0OoObJpARx92yObkTWf78AAVpdBGEDI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX7jD0nyXa5Pqn
 lBWyAuTJa5Vu12UuSb8TVTutAaxQGzIe9tkan3Cxavd0VBnWEqZJF9W7czsmJM5trsl/riVjsmK
 Rg+Mv3wRUYqjFURWjV2jo1yKRCAUQZ4=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28ee22 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=MOXV3xAwKPKYcOz0CJwA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: C0OoObJpARx92yObkTWf78AAVpdBGEDI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX7O4Eo8Kqcfqs
 rA299vE5Tywwwih4wVGb4BjlUfB9lR3hHHDaHX8rZteLps+p61SSivqdz174RdawEmE2hG++I3T
 z4Kclzt259RN1Y3i8lb9t3O7h/FyVmS6g1fpFrTMLB5NhFn6YE+JTFoGgo44kdTTAtaLH/xKxms
 eJQZJZd1j8VTo1n5nOzdRXKPITMB2nuH7PIOHhaWjzLv6APqIag9l0C3Hijw6X8YKl/Q/qxTRFK
 MlkDOp9A7rPJF3s3+J9Fln4QDk0gLAoeaDg7DJTP4HaecZQclHbxKaSF/G6m444iHhhG5VQt/Wr
 RXK/+DFCrsl0YalAgo3WIXGgLMfuouaJH7V7+U6//5EvAWkRa9Hh/wn0x4oU6sd8QhcACeQ7XUC
 zYNjUB2XVBeW8xq2rk4JG0sNxBCoKiUo1gljUlODJvtkgnyp9ZgvUdQN1giWIh+/HF4e/lac4NE
 /B/0fkhBTzu3s/wAUVA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210025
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

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The SDM660 GPU OPP table carries the DDR bandwidth of the SDM630 GPU,
> which sits on a slower bus table: at 266 and 160 MHz the vendor kernel
> votes 2.2 and 1.6 GB/s, but the table asks for 1.6 and 1.2 GB/s. The
> commented-out levels above them carry the SDM630 values too, up to
> 5.4 GB/s where the vendor top level votes 7.2 GB/s.
> 
> Use the bus-max of each level from the vendor SDM660 table, for the
> commented-out levels too.
> 
> Fixes: 05aa0eb325c9 ("arm64: dts: qcom: sdm660: Make the DTS an overlay on top of 630")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
