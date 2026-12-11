Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 509B6606A336
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 11:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CZPVUaq4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iaB82ur2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B7DE611333B;
	Fri, 11 Dec 2026 11:06:17 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 99DB21131E9
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 11:06:05 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8pV6b3513050
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 11:06:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 WS2gq5dxSh+Tk1I655G1h3na4sqHgujpEXqWe8/87rc=; b=CZPVUaq4Z8ll13yW
 A9hSEx3NZ27194AokziP4viNM2ACZGPfBpXXnZ0peY8oRu1PhJmRjdXmWFALCy5s
 w69TEJn2sS4OZkctpEkXLMXv8FN5jEenvaRviiP3iGqhoT7HOFVp07fPx0C8ykZc
 wCw6Yszs+r8Zgkt79i624IfBA6fNHDnRjhyYK+PgHd6KORuUmYndhzS8SoCRX0uW
 WnAWkb9KGgYJejt14HHBv3mp3DKjbLDH509E7T7NzggsB+vQWa9Ne6WTruZhboo9
 Iw4M112Kdp8TzrGkDpNwPpTKxHMGkmtqhHZH4Ui/zstTZdc/RVqw3NB8WyFSNBHd
 rpBRsA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com
 [209.85.222.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdb0bc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 11:06:04 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id
 a1e0cc1a2514c-990758837bdso9220241.1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 03:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796987164; x=1797591964;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=WS2gq5dxSh+Tk1I655G1h3na4sqHgujpEXqWe8/87rc=;
 b=iaB82ur2MMCIav74kH18X3g+ihZ4nexNF2Ue5BX25ZjP3nRKNUKU2TzO4Xqn6nRCnK
 EYy1mJJ4dRLjirYgGMXawWpsfoZCZFzSsiGYl5l8ggmJ+nJuM73JI5zgj9+eM2SbDupe
 MWaOZARNr7GQANPqyewO2N/BZcJKvZ5RbErHU5WSVLgjoOZc3w9EaTx4BeSvJB7DhDqb
 T2bztsq6Z78knIx/8w8Z3OuzeNDFOg5pgHAPz4mfX/YiGPTeS6W5SbvSzrvWwCBxDf7c
 8d/a6yuEUH3oFPvzR+XkUBcOLJwHfTSxQPzCrkDWWx+6G3ITIcoU0H0wZm/VLA0w8PjH
 ub7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796987164; x=1797591964;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WS2gq5dxSh+Tk1I655G1h3na4sqHgujpEXqWe8/87rc=;
 b=Y7oKxtaSXT/AVGZwBv+AMfwwS4aHccEMvWBa7EixadJxB/TjJrgA40rU6bwEq2gBiT
 up0P4DsCUaVFy0sBrdyEOrP+SXB0g0d3RumDcAf3/tOaTUWNiw82sJWJGUjZPyfrIZpK
 uzE6XNOPrfH0PvDDN6nUT/VdfDZQtP47hhYe6DzvtgoV8dfcYxmyhe3XYC0O/dUwzau3
 T49Dnx5Twz8O6Dxxwszz61eMbKFaRnJIjjCcJ3x4XLOSC7pZUO1K0aSxd/YaLyrXLx2O
 WYVZpabP9ko4tTQm3SUuAKvrY9j46A1m+X+WD6Sbo0c/tw79Juq390XCxkYk4fXdCwc+
 hrMw==
X-Forwarded-Encrypted: i=1;
 AL+hErGfhamdg1bdwYS4x1ytelsFsX60JctzuiNYQcBXWDWBFONe/GoG73C+u4/phllPD608MIOknKYtt3w=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHOcbt+Bs2fJgEXFBsf8a9k99/rnTJSSSDXpP3ApCOAfE/8TO58
 DBC3EaUFdpoOthmZcS6d4MiFazz1hbg33cWYWi5PbBivSm4M1trnFTfv8nweEt0Az39w7bYBymJ
 rFE5hMGYeY+ITNuHfXpgC9s+DK9KRKIOy1nPksvHXkVOsZ8Lxj5S4cyr7/Vit6yG8tM4dpuw=
X-Gm-Gg: AZFdTZczR1C4x6RmTLpxcOfvTxRKztgxvQ2vJxscLTFfJFRxFQ+qw18nuT5jQaZ0dZv
 +PSOxa+fxs2iCH2+MXfpFrH5pzMIpd2SRQwzy3Qox7P4Wm+SctYhNUdJx/Jw0EHELXP00TRg6bu
 vYFP/t5TX5ahz5lFV2BktFPmB4dgmQV7oQx5ok7DkTNfPyakogP3NBUlaUjIVEOLuqa1B872tz8
 33kcUDF5XtJZFlfelBdgtp4zztjkufzanvLvpwxuOKIwjB8CqPCHfEWkp8hNWIl7LXHZGTUxMmp
 wr00ZcSWz6FQ20CejgzZ2duFrd5KjR7O4xBSoK3e+zccnzR9zlNg7xB+ijKKF72umuhi+bVqoj+
 x7G63qh4aAivgvkhoA7HTWLHTUU9W/l6HblqP1iQOmXj/bNo3zdh48zmuM95jjOwN10K92sg=
X-Received: by 2002:a05:6123:5c5:20b0:5f0:394c:1d59 with SMTP id
 71dfb90a1353d-5f0676cf77bmr1586365e0c.5.1796987163966; 
 Fri, 11 Dec 2026 03:06:03 -0800 (PST)
X-Received: by 2002:a05:6123:5c5:20b0:5f0:394c:1d59 with SMTP id
 71dfb90a1353d-5f0676cf77bmr1586310e0c.5.1796987163429; 
 Fri, 11 Dec 2026 03:06:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d0bc65e6sm68878066b.72.2026.12.11.03.05.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 03:06:02 -0800 (PST)
Message-ID: <ba4ca3fd-c49c-4b9f-9851-861483ad06f2@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:05:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 05/10] drm/msm/dpu: Add INTF_9 and INTF_10 interrupts
To: Nabige Aala <nabige.aala@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kuogee Hsieh <quic_khsieh@quicinc.com>,
 Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
 <20261211-nord-drv-dt-v5-5-e33a86730caa@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-5-e33a86730caa@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: TksJIUpOs5x40vyjAcR62mO9pShf2FBk
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bd91c cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=ReDZFTIDzEE4zWO0opkA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: TksJIUpOs5x40vyjAcR62mO9pShf2FBk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfXyw+GYYYiL9ZR
 jp0MmDmeYw7PuVhUkUDGAA+rqNKCWB6M8t7dkVAFGYKN0irHY4/lgnv4ANUZjnmFrIIOZvyWl5M
 X0zMnD1sPyRKeNybzGeZjmalVvZRXTkdw6Y1CYWFFfMnHAU9fYrT3VWNtsAwqaJ5KgsPYzU51c1
 iTDpZXLtrsHFH3vwc4j5Ecd4Pynq2e8ralKrEaXILrxiJOp69LBsNV4mA5PBxr6FxVpiH4dvxZg
 j6TEFNtTbLyB0bZGbLpb2hJ6laj25UBPjK5+i7+6/Jp2jRRvbNfuFvYOPyuSIoeG2ZlA3fOTrRI
 4GrhSQe0H73XYeCgWvavV4fjPTULhKPfOXAY0nzOMY0qtrWdbCCrd2LyS9eEaZmTnR/l+Xnm1dQ
 X1nIXUBPVrdxKBt6/yAdBNqquUL0AMvThoALqUeG3QO89+PT0ShZP7xVA3J+aW5RCGRzR8wEr8g
 NdyQKBSosanHJaMZlUQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfXyAQRusMOLE0k
 uEj6idt+OHXiW8Y+l/3SIwOcMjXsqo4SBziHW1Y7XN0bM5OsYMcBC8LW8lbDHfw5XxVIDGsnaCV
 84fS082VwJrxXEMMKDRhkpvHXXlfwQ0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110044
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 11:53 AM, Nabige Aala wrote:
> Add INTF_9 and INTF_10 support in the DPU interrupt tables for newer
> MDSS revisions used by Nord.
> 
> This adds:
> - INTF_9 and INTF_10 to enum dpu_intf
> - matching MDP_INTF9_INTR and MDP_INTF10_INTR enum entries
> - interrupt register mappings in dpu_intr_set_7xxx and dpu_intr_set_13xx
> 
> The dpu_hw_intr_reg enum keeps MDP_INTFn_INTR entries contiguous (0..10),
> which matches how MDP_INTFn_INTR(intf) derives the index.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c | 20 ++++++++++++++++++++
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h |  2 ++
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h       |  2 ++
>  3 files changed, 24 insertions(+)
> 
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
> index 5b7cd5241f45..c9c297ca080c 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
> @@ -206,6 +206,16 @@ static const struct dpu_intr_reg dpu_intr_set_7xxx[] = {

But DPU7.0/SM8350 only goes up to INTF5..

DPU8-12 go up to INTF8

Only MDSS13 gets INTF9/10

Konrad
