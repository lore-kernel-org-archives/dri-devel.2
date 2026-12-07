Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F214606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfAiU7C2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F1v1c+EI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F4C110F31D;
	Mon,  7 Dec 2026 12:56:38 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 098E310F31D
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 12:56:27 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7AQ0o7070670
 for <dri-devel@lists.freedesktop.org>; Mon, 7 Dec 2026 12:56:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 gZYZOHXHU08ShvNC+TnbUM2QU+kAQQCSnyrchL6QMXY=; b=YfAiU7C2t7iDeaPq
 dSaZK3up+5VYc8Tr4UbtMiapcMp6bz+vmQOXbPud+VJmwYLxEbC6wrR9uVS8knIS
 HmL3Ctf9AIIvsyXSSD9hJXBH1WBMuflwgNrq6XObdbORSUZ36WNiAI+1Qtyc9rGI
 97Y5AOeit+SFcuSbz3d2jgEzsCCsOJ7ZuZayIzWK6nsM0xB1WHyqLQnntbw54OUl
 5JElm3fw9FwULnPAMBKmZ+/kvFSUBsukNuvbxu/NkSz2a+3nfct8zItVuF8LbmKM
 rz1ZwlqCbghzwDVX8gCtwisUvd9RTURHYbcd8riC5VBFrWCj96JZfPQppDNI5Z8u
 Es6L7A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8gvnu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 12:56:26 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55c4997063aso6434231cf.2
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 04:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796648185; x=1797252985;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gZYZOHXHU08ShvNC+TnbUM2QU+kAQQCSnyrchL6QMXY=;
 b=F1v1c+EIcWw0cPbEHspjPE0KNUDzcHx1DWe3TMnYQFLdmgx8l77UtD6T90f4P/moUR
 Ce3aFEkz/MVM7D25/vNXcksAV7+abzK+HzSp8eP6ofvxveKtaT/ZWayHIO6P+ZlkqJ4l
 68exlKwAM04X6GyJPsNqH/NgMD/Lt85/sn9WvxAoz9sJ4SOUe6r02k0RJ8ah0pRyyE3j
 3oCP7s+tftIUDgftfjAJSor8Uz4uWr4oKfG4DWKkm2m3VxFz/ySKJ/XCeUMFEqAfiSF9
 z8rKAXDeloEX3A/9mFmHPrUuJrJc5eg95KQCHeqpGlYT5FxgXpH3EV6UQuLLX3PKid0O
 M5ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796648185; x=1797252985;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gZYZOHXHU08ShvNC+TnbUM2QU+kAQQCSnyrchL6QMXY=;
 b=n9p1gJd7PHCx0z4pV38LPYO0H3rKTTaWXhXtMKekD9ZEVf0dUV+z1vf5BvjdTkpF++
 Okwml59tuBFjzKDdFx+b0EScirgTZfC5u6BfInpMErdU84b38asCmkxnwaCDcUI8VM8p
 8zVB7TXEPfSFHxkXTMBUjGX6ImtYe4vkycLheDsz/rs82bCkzMDpK+cwoEJcFLMsbwE+
 8+n+fS/ogxuaJGxJIn4AoDwG+zXWtjX8W2fovqprqXtfHSF/J5Q6eswpbfpxc4yJ3W7U
 4wblQWhbFlghlCG2Y+6U1OiuGNB/FQwv8zq+bUBD/asmoIzBBkFVQsRsb65buAZccUlB
 IvzA==
X-Forwarded-Encrypted: i=1;
 AL+hErEUbhsLh3rARkIlkcmSonihbRHC1HAnztdXQnmzNAf0AgNvcN7vVR4clI35LDIv3nShVQAlU5WFKrU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+QeusxmKIUM3ourSvOXO09QPKD2RUE3jCEaGi1Evva+KG9pYOD
 g3wWQQGZPnFqMgx9/4jIcU9b2rqriosWiFOJNWKpI9ccoPIeNkS9oYvfvYPoMxw6QRcIywnkg22
 joI927wG5GTetW8XUE55NM2gge96X/45n+JKOGCVqJRF9SGfcs4PJQQkEsCgU6V6tJXvlyRE=
X-Gm-Gg: AZFdTZczJ+97byPHhXE4VLeNvPKuIaIZca9offalWYFBfg7dduuezz3Ho4RCyG0ji0R
 Zb/hsVwQtjzhlBKJSgKQwKPOEusgYe83UbmkxhlAG7CX6NKgSZpM25MnsBVWtQziDunCOy+jDtu
 0CcbpTaPGB+u3iH41ZeA0niTXK57RF/6MqYkk13CFFma1G/mbMFVkrOORP2kO4VGjMjAgdXmjNd
 bzd5R4tV+KM/+70T4cfvWc8Ia0hW3Fj3HJnPx/Qg/UUn10efZ6rGYNmQzwNDkpF1MyErS0Q1U1W
 Au83eyEEgd/76IZBFdnOS82bgHxbP6b4r/r8L5wDVNJBLfaXCqElCXjpUzirfO/q+xoDtfW31kZ
 aMLIHaJPPPFzBIm+8dISXxPtt62ehxQAxd0zhhTQb+JzMPxuqc/vBQKPmQOGr72+JrswTTA==
X-Received: by 2002:ac8:6145:0:10b0:54d:abe1:b2bb with SMTP id
 d75a77b69052e-55e464990f6mr121311401cf.4.1796648185146; 
 Mon, 07 Dec 2026 04:56:25 -0800 (PST)
X-Received: by 2002:ac8:6145:0:10b0:54d:abe1:b2bb with SMTP id
 d75a77b69052e-55e464990f6mr121310961cf.4.1796648184609; 
 Mon, 07 Dec 2026 04:56:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c525b2b9296sm422927366b.9.2026.12.07.04.56.21
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 04:56:23 -0800 (PST)
Message-ID: <b041e147-e27a-4080-9585-df99ae2b64cb@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:56:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/msm/dp: Skip IRQ_HPD handling when PHY is off
To: naidu nama <naidu.nama@oss.qualcomm.com>, robin.clark@oss.qualcomm.com,
 lumag@kernel.org, abhinav.kumar@linux.dev, jesszhan0024@gmail.com,
 sean@poorly.run, marijn.suijten@somainline.org, airlied@gmail.com,
 simona@ffwll.ch
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 quic_riteshk@quicinc.com, quic_vproddut@quicinc.com,
 quic_mkuntuma@quicinc.com, mahadevan.p@oss.qualcomm.com,
 saurabh.anand@oss.qualcomm.com, yongxing.mou@oss.qualcomm.com
References: <20261127072055.2144407-1-naidu.nama@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127072055.2144407-1-naidu.nama@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX4S0rq5zXuFvz
 TTYY6sCAKMm6wOUQywXjkcSsBfDj6OApk9OPLPScByOIkhfZufnoBeJParSlUX1+LW/BOm90/GI
 x3rFCLsY5NN53FzchMp1q5xvS3tucSM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX3HRrHJOas9bI
 zJ1dx16jogfJWaQM6hh1JEXd78DPW2CMZb5HhzWjBdFF00BJVOTcH2eom+TtK5DWHGA7WPiu8vN
 IdyQalB2TwVCskFGwG+t+7wTKeJdZG4RrxasKH+RnTrrSIGfN1MHfwAYh1ofn8sMkjihXgIRmdD
 1B+QS87bJwT0PlaVyvpFqsGUKeTjWlsW5L0/Ffc2HbL1mGolZXzpAaJejfnHRuYaYU8C94iiEE1
 0LPm/215wcJcvDu76WOq0Zyry6RFdrEZeqQy2DbGsaKsugOV+5Totf/enWWyf1SplL8B/k/mVvo
 Xpir6J/BcaQBg7n7hk+GSZ5OkVvXlrI0CTLjTu3rIFhTVDC/2siB81i3JCd94GIYonCVS/2wKzV
 goGxdGQwweT1MeO/om1QT1OO2cE9o0O2qXwhCpUJFfpqSemcMYijaNpsOOAaAAqxx2QuwfdZ2YX
 BwdxJWprKVdm20lPEAw==
X-Proofpoint-GUID: TkSgsIU5rrqNf1qWIaiQlsd52kKEp4ru
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16acfa cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=aZkOd-TwYzpFp2WAMfEA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=a_PwQJl-kcHnX1M80qC6:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: TkSgsIU5rrqNf1qWIaiQlsd52kKEp4ru
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070041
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

On 11/27/26 8:20 AM, naidu nama wrote:
> When DP is plugged, IRQ_HPD is delivered when PHY is in uninitialized
> state, In this case avoid runtime-resuming the controller and
> attempting AUX access for an already-plugged, while the
> PHY is uninitialized state.

I'm having trouble parsing this. I think I understand what you
mean, but I think the message can use some more clarity.

Also, sashiko has a number of concerns

https://sashiko.dev/#/patchset/20261127072055.2144407-1-naidu.nama@oss.qualcomm.com

Konrad
