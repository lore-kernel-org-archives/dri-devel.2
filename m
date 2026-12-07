Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 236A2606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o7YAxIly;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Amg9BaIa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 80F0010E528;
	Mon,  7 Dec 2026 10:34:26 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F11F010E6BD
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 10:34:15 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7APrC0069415
 for <dri-devel@lists.freedesktop.org>; Mon, 7 Dec 2026 10:34:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Z4NxsZTPehM+rWPYd4U26wdnacHOdgTTr8CQSBByF9k=; b=o7YAxIlyCyhZXC/Y
 INwS4ogewglVDVIzirmeDcijYcO1pB0PfmXJB0ZxJMvyzB2qPdCKFJLMO3Pj1o6w
 P4cGcJ2dz0XdadAqOXXs7dWTqnKAI3Fy/XeGT0OcF5ky596DmSNa5rOOBZIvzFNF
 MrtRB1YxnvoWUeLBTlSHNsqMYIzgWrLKu+p3FO+38vWE4XuDu/hT8oxIEteJ7I+u
 2wJL4nmEIGcSLBPRjMzLGp11DAkX8yVYC++pPhP1X+nERcqP46QQEizX8Hp229nA
 gdc3x9FhmDPX7JXBl1xk7HZPzAX3VHOrUaIV/5BBW5zM0OxMjRbkWxJGAmvJQgLE
 pkDWCw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8gc41-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 10:34:15 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-536540909e5so5892421cf.2
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 02:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796639654; x=1797244454;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Z4NxsZTPehM+rWPYd4U26wdnacHOdgTTr8CQSBByF9k=;
 b=Amg9BaIajiMM7AZ0iH65IKr9Y0sVoKWPc0NXDGBD6lb9GH0Vdyq4o0y9JJJZn7ZL85
 4b7VapUcL4sK4sL0tONYg1qipC5lWY6hul/VLQOAuVu0nkH8qOPi15b3CXJVq5/a0O15
 39A3tFjL0dRIjBHCN05vwdCdwl5VLlYdazdfrEYHU25oTY2QYtxOJg1FDFzujYvnhjPs
 RANWjTnUDsfnYWpO6+9WPrRWSjTfa9aWdA2lOTohqyYtaW2zRZbHrPpmuu5QjZChLqya
 rlgcy9zP/csxGOoHEYl1q1jhrmkEOdfbULEQOYH0pqan0t+WI2CJ7mvjjfInBNKoDkuC
 g+nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796639654; x=1797244454;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Z4NxsZTPehM+rWPYd4U26wdnacHOdgTTr8CQSBByF9k=;
 b=yz2k/yZFNscCx5VpYfVKNp4jhUKAUgZBg6A2JWp8VPklm6+76ssTltuLANJb0HkDFC
 NKLhc51sv1OwDEXnf1u5ki7kiTalxW+Q4PbddjS8A6lOLVBWV2x0an5slgUmmn8G5yXM
 AVdM6669d4xAOb4Ph3fk9fIUqTxIHT8VONf1CotaHrtRkz1DFcSEWoB4Hw70PjZuY/Yx
 xlnyc0yWXx/fWoH6efIpTxyJ02KJ7itAwVzuJv9yVOkf7wpjtebhgIctLKRCPC5lkqTw
 D4cDpsnWRQVXRMebVJf7uvLVxSCR4FekK2/Po3bCwP80eqsI2MkvRX0CMy9dm8CU5mYW
 B0rQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH2qycTCRT2AQLGJneI8hC+vQtTT2YCt4XEOwWnuWULyEEkfNSqFfrKuYxjiUGLmQtwZaVjsGrvf7E=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8d5bIp2tfn3uSoZov1+6JTnh3psAGaElR9j7/JU5bsAgEi5SM5
 y1neqvZ7a1bjHnZe2urYRqjd1Q6QAwyIoMmdq7KyRWpAb1qFeV58Rxj59NFHCjxwbyVrOoMRpUp
 cmphRUlOQoG0AFe4zI3xmVGEB6kcWs6pkzNvXoW6cwIWFobR3S2itb1w8oqJKrmRYhtjaOG4=
X-Gm-Gg: AZFdTZf6GOCidJJ6xRJl0stuQZoou6A7tRjoT/Qo+r5CIbW7kZnTW2lhKaAmW08Z1cF
 L30FK2Awf7TFNUrIYYRUbN7SqDqwdRPmW9ZbMhS0YZxulEEDENgx6r/2rByaBalx2Zo7g926WM/
 RvZVL5uIYfbmVdmhs4KlZ4qyizC13O/5ffokHJaKK5rHZDIZkA9VZWz19SkJ6NF0TlA7evsxtc0
 PIKWBdLrN99v0MU78NkhXtNH9q+prDSlbJa9ubUa36xDbKRYIQnsaLaNuqtx56iey1FGylOErkI
 cAAFk2Ssaf0WgdVS2L8eA01FO8Z4PBg4qNLCPqjie4s8/oTOKl1hBlqLHBJNGNdtrTT27kUSxZo
 GahexrMQ2JDk77z2g4KHQ5Npdxe3nf0/TmfEyNsLbkP5W50KnAYHU6u/oHCvcQCmlbtruvw==
X-Received: by 2002:ac8:67d1:0:b0:54b:18a5:ce08 with SMTP id
 d75a77b69052e-55e45ebae5bmr110534411cf.0.1796639654208; 
 Mon, 07 Dec 2026 02:34:14 -0800 (PST)
X-Received: by 2002:ac8:67d1:0:b0:54b:18a5:ce08 with SMTP id
 d75a77b69052e-55e45ebae5bmr110534001cf.0.1796639653550; 
 Mon, 07 Dec 2026 02:34:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c525b37fcf5sm399526566b.29.2026.12.07.02.34.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 02:34:12 -0800 (PST)
Message-ID: <9a6e206b-fb04-4c9c-8ac8-1a025769cdbc@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:34:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/msm/dp: write the Qualcomm source OUI before eDP link
 bring-up
To: Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261205-dp_send_qcom_oui-v1-1-b0b2332dd226@oldschoolsolutions.biz>
 <a1d80aa2-aba0-494b-b506-5adda8b9a254@oss.qualcomm.com>
 <fa6ba3a9-d780-4ee9-b388-3b7a4e879903@oldschoolsolutions.biz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <fa6ba3a9-d780-4ee9-b388-3b7a4e879903@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfXyw01tbNdRy8s
 i96Tv4M87Vm3/6oiipKS/yO5nZQcL2GvBauNGx1dceNfZEdvB1QfIZhw+nyDVRwMSFUaVRDF9A7
 y1eakxg2+CjGZVWMqX1xO1qeJU68hBk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX/P6SQLaggg6J
 MataZY6hOT4oWPanj+6/+LvIQwv0r/etcJftz0mWLCKkcRO5gptPsS/M1pYkZmImne7N6i5dIJf
 XNabyfLdL9JJyTCGv0jtjGD8IwAhyAgSTt+mzTya1v7t0FiP8/xDP0J4OHieHwnOzq1GViWqA5b
 sxA9VkQJAALFK7AMkn8jP7gRhIB+wyGbb8v377a2IP+u+Gcxw2+4M10kgguBUfr/faK89NJ0YQC
 89Q8D39dure7S+ErWoJByrp8jkfqhJHCyHtePrxfQAS4uDWxcadzZ19WUfsX66KV80Hnu6I4Lve
 /smCMAIYe6yj8mwICD78nmiyieTEFF4ToF+Q4LbU3enE8vVweprFyMR2MYwfiWsh3B88DVah1zW
 K3JW2nNztEc7pxAEhp82NbKIGAwkXpxJUMLlb1Mrs6paG8yA8ob/u01o5+Mzs54ZPQS3mRIpYge
 G57FHFcYvOWzSZ0O/sg==
X-Proofpoint-GUID: dHtoaBVQ2CsRkk9Wk8ju_n_p2208DYTP
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b168ba7 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=5Xsz-dgqcaLEu_x9Q6AA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: dHtoaBVQ2CsRkk9Wk8ju_n_p2208DYTP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070031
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

On 12/7/26 11:26 AM, Jens Glathe wrote:
> Hi Konrad,
> 
> On 12/7/26 11:23, Konrad Dybcio wrote:
>> On 12/5/26 10:55 AM, Jens Glathe via B4 Relay wrote:
>>
>> Assisted-by: Grok Bot
>> This tag has been deprecated for a while, checkpatch points that out
> 
> Okay. So only in prose?

TLDR LLMs are now treated the same way as grep. You can say you
used grep, but no one expects you to.

Konrad
