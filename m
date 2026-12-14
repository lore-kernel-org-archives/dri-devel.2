Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 136E1606A329
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pn/PSErv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dNgBFdSe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D45F10F591;
	Mon, 14 Dec 2026 13:05:24 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7AA8610F591
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:05:12 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEBHZKf3307833
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:05:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 oHgV/QK3BDmrtVrXGTEzpSTyohaYYUSgOyuatOH21qI=; b=pn/PSErvMIQbcRxh
 QyF/7HyiVQqHTjhBpK1YWj+BIt5OMhMfONqnddPOKRHrSJEmJGHB3AIK5LqH5h17
 hIjiKa6JXZ3hxlZrDPARDJ/zhX39IhEKaT6eSX+bSSuVsiGsYX8R+PM9E4X3mIFq
 bWDLkwb2qIrx0bPzHnzHDAKDnqtCRUztXNhHKNpKFI8531Q/XH5De2SsJPRiY3lG
 gwIFmOjuyB+hgYzWSDZm231kF0Z85N2L8SFBZOdtn93/Dtg9TkpCbOORI+vvmLw6
 gaRu2P4mXNaiaI3dBW3qYS2Bogv+y660RLesGJ5vg2+NqHNV6TGitCLg0emqlD8n
 n12E1A==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com
 [209.85.222.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd98w71-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:05:11 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id
 a1e0cc1a2514c-99e2ae86687so40816241.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 05:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797253511; x=1797858311;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=oHgV/QK3BDmrtVrXGTEzpSTyohaYYUSgOyuatOH21qI=;
 b=dNgBFdSeYr0zw1NltxK77AXxWMapU+o71MYlrIhfZgf1aEJMcFwI5zADiQ2F/DoGoY
 nXLGkyxDOSqB4jCnyc9a/vDku89kzJrmlzVHVM4URJIe9JHNjQWqaHSWZiaHhRXv9Pcr
 XAn6GxazjdgiduUkbH8K/qRCyHRpnClVsJDUphe4Ey+rQSdwYSAiHFfQraR5UItChKWd
 f+7BtEjmyH/8d4jmMe0MkemN1yZP45JOUtlA1f4Oz0QUmAtQz6rmoL6mUaRK9whpcpsi
 lAv2O/IDKpngCYbr/BQwwkDQQaks1LPgYadxX5tObPT3FdVVf5PqfI4YlQjyrMAFE69H
 fkoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797253511; x=1797858311;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oHgV/QK3BDmrtVrXGTEzpSTyohaYYUSgOyuatOH21qI=;
 b=QFMi6damRHMj0laXOrrPLw1b23rm3vBOxEzlwVePMWjC4I8IR58pY36+Y0TmyJ8sSy
 eBj7FiXxHx/sq0OIBoHDajZ6nwflqSR+fdQsDKB8bdP4aBm0tYPizgg+teSNaGW11Pcd
 coGYbAsB+9lz3E0i/cSq4Wqd50PDdDNopJrnHFwPXI5+w4tEo0p6wB/oA9yxW5jCEAzh
 jFwObNnSBQ1yoB4S6TnzGlFOpX96VYtsK7TUI10PrmvHSL7Z68Sr0x7dsK9NTfeV1TUS
 +1ZAA21VvNYmqGnBNE/70oQhpSfjYJHZPgFMzpSZ4T3iYpCnIu9UFxmL7KcSLltqFxDi
 /SHQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEJ1b9tbgPJgUZBQujbTYMfw4jo81Mk8ImzE1604pIeBBjxCR6gKePPVgGB0NOtl5qR2dHqPQnHf0U=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHgu6hzlz07hWAUEnzgeWaQ4aMpkVyk3nxiUCVg7w29pjWPzKOB
 W/7OfMM2TrHquJU8k6aqs3U4wMsiHlgm3qreaQn0WxMadj5gM8adnLtlZOvjJcP0tmIolfmbHgM
 vJ8Vr9C51QHcgUTL8u5PxFwVQLkmHFvHFASNqU/mmz78CbQxF1L9Wqy7CyqCGbb8S2b12oD4=
X-Gm-Gg: AZFdTZcabI4tEwFf12F7Yz2n/ZxgzazLygYA8vQUdvOOS3TPpP66m+DJMUvJYn+hZ41
 54shJrtzvxaJyAGKarqlwixfuF9h2Geb29NtK1A5kUqPeHSpE+/kJSvz8tz26CZ0GqrXQDlk/g4
 3DwvGU2aQD+oghgdhgq4DwHFx4Nc3riONvJtMWf4DCGLOu8x3QccqWddrq1nU6Y6Vn1RKlnLdm+
 d3/nXh20QAic2P+rKYLazLPvwMJVX3kOLl19uIjp5qWoRmgTPOtdLnWOwgmECwrTFeJtz4nsX4T
 J7hAO+3iy04ah3wBqj8qYMLj3nc5iofwx6r2rPIX2zIygvbbS7PsCsCHMaVD5yQA1dneRt5yP0/
 3XXrhBnj9FSrPSzXxzeh8wDAopTRtS08lZwkcYFgEcFM04SKHzw3Yl2d6
X-Received: by 2002:a05:6102:6315:20b0:7db:2865:f44 with SMTP id
 ada2fe7eead31-7db7c32c8fdmr4770503137.2.1797253510122; 
 Mon, 14 Dec 2026 05:05:10 -0800 (PST)
X-Received: by 2002:a05:6102:6315:20b0:7db:2865:f44 with SMTP id
 ada2fe7eead31-7db7c32c8fdmr4770412137.2.1797253509535; 
 Mon, 14 Dec 2026 05:05:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afd13e1sm1316190e87.58.2026.12.14.05.05.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 05:05:08 -0800 (PST)
Message-ID: <247dce5d-45f0-4854-98c1-d3feebedc735@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:05:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 09/11] phy: qcom: edp: Generalize power-on path for
 per-SoC overrides
To: Victor Mora <vjmoralesmora@protonmail.com>, nabige.aala@oss.qualcomm.com
Cc: abhinav.kumar@linux.dev, airlied@gmail.com, andersson@kernel.org,
 conor+dt@kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 jesszhan0024@gmail.com, krzk+dt@kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-phy@lists.infradead.org, lumag@kernel.org,
 maarten.lankhorst@linux.intel.com, mahadevan.p@oss.qualcomm.com,
 mani@kernel.org, marijn.suijten@somainline.org, mripard@kernel.org,
 neil.armstrong@linaro.org, quic_khsieh@quicinc.com,
 ritesh.kumar@oss.qualcomm.com, robh@kernel.org,
 robin.clark@oss.qualcomm.com, sean@poorly.run,
 shengchao.guo@oss.qualcomm.com, simona@ffwll.ch, tzimmermann@suse.de,
 vkoul@kernel.org
References: <20261125202615.74643-1-vjmoralesmora@protonmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125202615.74643-1-vjmoralesmora@protonmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fe987 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=yyOWszR8abhIm5sU2DEA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-GUID: XExNdHBAtxpL4zU3wAp9zm1HQWJd7mND
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX458zpO776jsT
 2xCHehdh+FgoE+rB2rnum7foc3hhMQTIsPlNFFsM8IX42Y1VaXZjpGPoVh+xzNx7JU0TL3I8IoW
 CZ5eCvcUJebFTuOiFRiTNrMe+ilagDnOkUH/q1ClkvfOZB1irDH0WPeQepbrUi6LZnzude2Sshl
 WJfSe6yqBY6grHzu45ybM5UcedzY2wEkzcPLJNaBWCZij8YDKfsa8ALgA8cs/S43K3PLpEJuse7
 cl+tagnkne6GYqThQeAyV7eqHkZcjGP2f9cCpBrq3IoGAjyxI2ZjCH8RkxSiywTY4RBK8gR2jwY
 yuK/rMX5X+TLKjKRu8TxKnEphbqUw+vF4xyZGcaRKfswbHcGEYznhYkbSsPiYTbYulWB2tUMhhD
 oxmtOCKvXU11ILpFdsT6Grkd6FF2cgrFHm2fW4BsgSpuAdr8t/Qd5BvqYbUoBqTY/UOg6Q4uczf
 AMEP2BXgTxZr8Ti64uA==
X-Proofpoint-ORIG-GUID: XExNdHBAtxpL4zU3wAp9zm1HQWJd7mND
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX2uo4kIH9Kys/
 vU55fN408C9UYzwUAABQQox9xlVeOUVRqMJq4fGHhr3Fhld3wKtE1NEjiU5ajN52cwIkW6Vu9qi
 6WvH99kssXFXEiJI7gxcDCJR/rrvsWw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/25/26 9:26 PM, Victor Mora wrote:
> Hi Nabige, Ritesh,
> 
> On Mon, Nov 16, 2026 at 06:46:48PM +0530, Nabige Aala wrote:
>>  static struct qcom_edp_phy_cfg glymur_phy_cfg = {
>> @@ -1087,6 +1124,8 @@ static struct qcom_edp_phy_cfg glymur_phy_cfg = {
>>       .dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg_v8,
>>       .edp_swing_pre_emph_cfg = &edp_phy_swing_pre_emph_cfg,
>>       .ver_ops = &qcom_edp_phy_ops_v8,
>> +     .phy_status_reg = DP_PHY_STATUS,
> 
> On my Glymur-based laptop (Lenovo IdeaPad Slim 5 13Q8Y11, X2P-42-100),
> the eDP panel only works when the PHY status is read from 0x114
> (QSERDES_V8_DP_PHY_STATUS in phy-qcom-qmp-dp-phy-v8.h) instead of
> 0x0e0. With 0x0e0 the panel stays black.
> 
> Could Glymur use 0x114 here? I'm happy to send a follow-up patch on top
> of this series if you'd prefer.

That's funny because the right offset for Glymur here seems to be
+0x110 (DP_PHY_STATUS)

+0x114 is AUX_BIST_STATUS0 and that register doesn't even have
anything at bit 1, so it should always read zero there..

0xe0 is definitely wrong

Konrad
