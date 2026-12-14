Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4460A606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aq3dJ0sC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R6I0pvRy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A6CAA10F439;
	Mon, 14 Dec 2026 10:12:13 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 90E7510F4A4
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 10:12:02 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BE8BdRW1569233
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 10:12:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 mSfD+GmcAD5DFvUEJWulba3/JXR6B/oyuPu6JtQ4Yjw=; b=aq3dJ0sC95VEy9Wx
 7OXxFzeIA3hIL7q4OszodccC9FlSwTKe3Bu1K6B7wJVarRwtFrd2kaw+c/AqdO6z
 Kj7GyKMXU8Kza79wARwDpcQc9hgukg4WPgQAjJmA39wI3JjO5BpRB4IR+yMQ0r+f
 nkEuwZU7eyzxtj0sAdmNIUZCv3hpvhBkYQo30sG3EKwzv+0Ve5FqGQhmOwcZYwLq
 X8ZsGQvB8OeYRaTj2eWqBm9zdwTiXTlung+T6YO4zIv3RgqGwUmQk96ylgWlTIJT
 d+UbROncHs+KzEsJr6oyTuhZqLQRuVxv6nqh/g8gFmUp7BLjaBWE1Cb6XcThI2tc
 689wOg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0fvg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 10:12:01 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-536540909e5so10663271cf.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 02:12:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797243121; x=1797847921;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=mSfD+GmcAD5DFvUEJWulba3/JXR6B/oyuPu6JtQ4Yjw=;
 b=R6I0pvRyh/56+OvUqiX7O5bj50hHg8qJquuCGGax2jRMYnKLV3X0NRmfnLn0Mx7ADw
 o9alIoY7fRBrH6xIaINNQSIbj6cOJ+6EnqwA8XEhT03xAhJA2AJ0BuTQw5x8gDO51klf
 IhE4RieonmvcluWuf1ZeYioxL7NdvrXqwZm53lhLEep5EVSq2EgSGEXpMVh6L0g6FA7U
 rGxkfzbD5oSWK7kAq8XOMy/mlzA1SVTt7JYcIKRTR/Y/uxu+RBbU3z2mAKY+D8qqIIEB
 nPuw17rtYGeWQLDN3oh/X3ovs365MFfCu3SrPNl5TxeCtR8BjC1kzWlQ94WuozwmNO/T
 lSyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797243121; x=1797847921;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mSfD+GmcAD5DFvUEJWulba3/JXR6B/oyuPu6JtQ4Yjw=;
 b=QyaS+JkszeTt+SJwby0w5iPXxPYoUXanF8vcXHBYrxgwHkDby/0akDeQguELDC+RML
 +dVW3oPmoI5DWZrftjyc8dYZb3T/vJlM5SZTXBFme8Jzp2uqWrL2GoIra0wIG/qGo4Cc
 H/YrTkVNrlhLETpShnn7FTID8RyPVyNeTfnhBwpAW7piPKhOIOjRWPdW2NfXmxMHaggK
 DMo6ieqeBkzqavgA7G9Qm+tcF0vYLit7oDeZok3v4kIYDXuaN6yHMqcXk7xa5Et/MAJr
 lRM0dRwc3oLy+3/cGuFBiyWtfqxj9S5AqY5o053OrOCUuupK91LRu0rXhZCBXVjFwlVQ
 dtUA==
X-Gm-Message-State: APuU4Z+Gh+Gz/filnSrlgl/m5rJuBMH1Rl5fsTT8BJ1gBt7NovKc+MKV
 +kk3jajIKE63i3mQqqKq69vg8FnbYyP5wJC7KL4IitCbcSl7WDHF05KhrMdQseqZYEZkGSJdZ94
 OI6ib4QKeTmW/bXvzNi2istCZSGUXnAntAiJcg/r2DuFvLWZEYWeDA8TTBuvza4SsbRY0YbE=
X-Gm-Gg: AZFdTZeW3O0TelHtw30CFJwkw12PUEM+SZ3KRJKdy2re0All1g5XdEyrnHX9ESYQ7hc
 ojgHlyGSuYGpJ06KlZiNxIu5u+hgOZJXcQrDUDBxfoPBt5Am2956g21ErKIIURCW3wciZbvdMKc
 dP8/uX2mqJSNapCBw+wIWuvtgYg2eA0Ih9ExoYg7usUsrqCXiUVthU3UmjQc0+yFsObfeOlMtFb
 wA6shNOdG2stZ0h2LWjaOFsr/EyJk5WlykLiCtgyqt6pnyyeyfR9bkw3lxxZ/F2b/VyrEyYzxVw
 zH7H/Bb+AzEd4g7tddKT4VhSERjNXEURp7Zl6PPuCAtafl4PyQeWI0PmoyOtoMcdjZ7RK2sg4FO
 Cy4FXVei0m4qvfJrQtyAsrvPUdxH9wbqgvAb9XMjLPQLzs7PtJojA0+kcYGZ9nOJQSsI64uaq
X-Received: by 2002:a05:622a:aa8c:10b0:55d:37a8:9d96 with SMTP id
 d75a77b69052e-55ea6aa3ce4mr126087051cf.2.1797243120650; 
 Mon, 14 Dec 2026 02:12:00 -0800 (PST)
X-Received: by 2002:a05:622a:aa8c:10b0:55d:37a8:9d96 with SMTP id
 d75a77b69052e-55ea6aa3ce4mr126086541cf.2.1797243120094; 
 Mon, 14 Dec 2026 02:12:00 -0800 (PST)
Received: from [192.168.226.133] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56017fe364sm156993266b.76.2026.12.14.02.11.55
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 02:11:59 -0800 (PST)
Message-ID: <f2165cb6-61a4-4387-94ac-023eb2e61082@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:11:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] arm64: dts: qcom: hamoa-advantech-som-db5830: Enable
 eDP
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>, dianders@chromium.org,
 neil.armstrong@linaro.org, jesszhan0024@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 tingwei.zhang@oss.qualcomm.com
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-2-a1e60279ce19@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-hamoa_come_edp-v1-2-a1e60279ce19@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: v_rPLTuXLd9ghYrtPSFq8wKl-hi3LBLK
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fc0f1 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=G49hyfSoZsOx8YbeFBUA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: v_rPLTuXLd9ghYrtPSFq8wKl-hi3LBLK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MCBTYWx0ZWRfXxLi8P6gyB1cB
 ogOjHiNAZBNQxXQv7BltBvKckwZzI0mTENYdmmjLMeyCpnRD+nVM/JL5e0OqAmCI0Jv/LdmpRE+
 kpgtcHL43Le/Wc9xhJvFk/ry2xoacPEFcX2Ex000hHrIK/jFGk3iHy2Z9Qb7C3KT73XnxlU+uke
 PPLzaw3a1WAqSPPj0rIMoBjXhwOMeGgjT0LGzLgfsxtp4Wu/8LB9NsKz/e3WgE6YUWJNems1Vmx
 QbeS4Xr8NAPEum0urUTv6X+EecizyagccsHHrhS7RbgCXLP2Q4K/ZZnAPfgEKrKJsSTrMRPUGW4
 QCFxeiGDDnIadP1nGZhqPK7sg3qGnTqh8afHNYJYRcj4UB69NG4JiAlKaAwKq0m/0YsyFn1+0x6
 i2R9VoJzkZtRoozV8o7j0C+A+O+vqEickKYBrvYT31bWdc/mNwns+hj2VREfJAjjALagGf1twjW
 tdmM8s51vtlxhW3KyAw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MCBTYWx0ZWRfX8Exai4J14oeB
 XhZERhEXxl8yfM2SL8XQweSjZ9t6X7t5YroCLcJtAwnc7ddm2Pr1UqEIoHiJXbRXRH1ahfXX/QI
 dpb+4bI+r6mP2j+7fczYWrDjZIV/jeM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140040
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

On 12/14/26 8:17 AM, Yuanjie Yang wrote:
> The Advantech SOM-6820 routes eDP0 (EDP0_TX0/TX1 only) to a Chrontel
> CH7513 eDP-to-LVDS bridge, which feeds the LVDS port of the COMe
> connector on the SOM-DB5830 carrier board. The bridge is not described
> as a bridge node, since it is controlled over the AUX channel like an
> eDP panel and is handled by the generic edp-panel driver.
> 
> Enable the eDP0 controller and PHY, describe the panel limited to two
> lanes at up to HBR, and add the supply regulator and the PWM backlight
> used for the LVDS panel.
> 
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
