Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B55F606A329
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bnHgEQxl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hom6Mvbk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E97E10E4C8;
	Thu, 17 Dec 2026 10:16:49 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 777A510E4C8
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:16:38 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BH9NGSS173008
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:16:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 fO3fkTuyDBSwAZ8xSwDTefznyvxWhmzSx5Yc+PHjBiY=; b=bnHgEQxl7Vk2DiUz
 TO1Fo3FIjTCUAtTBS9BfeVcGR3mIWjXmvw5ranaViePXTrBtkh8fhfABMgyFrLU9
 dvulnOrOGXZKtMmbCyyJH2ZYMKgpsa44S6J8Oy4PdDRcZSOZykSEI2w+Ve9H9dm8
 nH/hNEQWaWWXcggMxcqWkA4NiTWSpR9sQZuqbyUWGvu/EpGDc+TfymQ7+foXqOYW
 EnXNaeC0C651GRO+rBNDeUj/jcQ1R47d0guWr9LYZO8ct9nRoZ61b/OuBHtcvPA8
 2Q6gaDTn95AaTvVnKO6O8fw+d9PAh1yruQoKw1f6ikHfY7LzEPJlrB1nJd1zqYeO
 4qPVmw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2rnn6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:16:37 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55eac84f7b7so1620801cf.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 02:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797502597; x=1798107397;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=fO3fkTuyDBSwAZ8xSwDTefznyvxWhmzSx5Yc+PHjBiY=;
 b=Hom6MvbkgUqe3b3q6Hj83C1pRzgoBeDYeTc01Hxu+O9Aw5Wm2BzKq0uJfFQS4FHJqA
 luxfiyXvF0475ZxNt8zaLYdCjZjzIHObNHhElD66EwfFF0CVbI+AKdTGtSN+y+25Xab6
 NQvzINu1xG59JDsp6N+9SFrvbwfjPrlxPmPTbH/k5y/r6/pz47qEYTeAi8c5esYacJAI
 XNSLOLsCSmgtzNFsYrUZ58ekqOyVBhOExmMr73kSXqxLtXfao6ElQZLG09f/KBMsTQ+E
 yfYrZUVNNAD7MSj66rDAPApe+m6IG2XtKfljJAarOq83izPLiIOESMImWXeY28LvKwqo
 Bbbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797502597; x=1798107397;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fO3fkTuyDBSwAZ8xSwDTefznyvxWhmzSx5Yc+PHjBiY=;
 b=KiPuRG0gsF/RrUjrcNupXBpGGWO35XE7M3SnGYgJB7NdVZiyLpTeD1O9B+wSnxYljM
 xZ2YlMJWSc+uwJ3W/Jo84kHc2jrs5c4BuM00ptWExqIFaLzj6pcS8IRLnFwPEYCIiJrE
 mSqXzCUKPmgZ6TbBP4i8zINEQmG5UVUS0J/eqcjCtP9/QgElAbQyxh107nmLz23NHit0
 MtnBlQYfi74s8AfAn72JGG7Be9Sn9JSaOhuyefD1PQtv+XwMNTYgOQf1ADil3e+KX8dY
 PqyTp2ClnC4+fRaaaWrLRsfcbu5npqRoNTLudX+qJfSzPMX+MH5hoOEMOY/EfaU8RiUF
 3AEg==
X-Forwarded-Encrypted: i=1;
 AL+hErE+qIpn7sIdacHblI2UQosOsFSw0bKfkKK3cbTWSRXoOXQfoqzgLnWrwjLKWu09ebKMXixE/0XmdKY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHOS104A0xzQaUvK1IRy03J2O//lTjcjnhn6Z2gr0SozBiZfugv
 mdLp0d28SQiQC13CcC+WNfiAlpB1GEEFfBd1QNA+LG7U0sUwJOjlNFWX8qccW/n7vzdVuZjtope
 M/ytFnhQZTwiMP/Wv8ErMR6E3CYW2U9T235Derprew18Db65k4jLRL1gc6BvtPutPrgIV+pU=
X-Gm-Gg: AZFdTZcWmxI+VoI0TZG1h+qx26PP9KhQPygc2+m8FFieGluZtJubbygfdEQBbdwlGCa
 +B8KyZBLRGyE4QXBJRZowoBrScBkaRyhHj0mVLdTEVXfTxx9c+7CEKTp5YWeUh5TztQVTCnlQlQ
 auACJH82o3VnK5UMS+cjCUpTDgMzgsnzvUiOGSBYMF8faq+pQkKoNL8MCy0D3CRy3O6RqOUBKjA
 MfT6yeHOgbDtYqIJkiom84GC26VCMjPphxBKP5IjMPOqNfxfpNP1/y65Pq9UTz2dCIdFAYTSdQZ
 PqXyylM+mWkz5LVPfz82uO6ntJ7DzItjEY8hlP2encrKVfzbhM4twb6iO3X/AESJKNCCtVo1Rlr
 znckX7AHuXg69CTi8JKTUpcZ2b5XwpzT0a3YwtJhq3ToLk/Z2zxjoHCsvKdpEvsWldyCOzciUAO
 sxmeomLw==
X-Received: by 2002:a05:622a:a8cc:20b0:55f:df53:2577 with SMTP id
 d75a77b69052e-56050a29c82mr17951381cf.5.1797502596732; 
 Thu, 17 Dec 2026 02:16:36 -0800 (PST)
X-Received: by 2002:a05:622a:a8cc:20b0:55f:df53:2577 with SMTP id
 d75a77b69052e-56050a29c82mr17950861cf.5.1797502596124; 
 Thu, 17 Dec 2026 02:16:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670cae31csm162039566b.12.2026.12.17.02.16.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 02:16:35 -0800 (PST)
Message-ID: <d377711c-5e7d-4dd8-91c2-fc28e2cc68ce@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:16:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/7] backlight: qcom-wled: fix string detection
 brightness on WLED5
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
 Kiran Gunda <quic_kgunda@quicinc.com>,
 Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, mfd@lists.linux.dev
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-1-19c16f1f2afe@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-1-19c16f1f2afe@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: mtB2YSo7SgMuA-d8ooisLOo1-f5tyThX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX6Da9rQ88xQB+
 50FolYo/w+WWyhpcDHICzS11oAFeaWpi0chcDc7MaWkwW2kQOEzRA4BG2pt+PfCwPlVgtaKwyl7
 4YXZQMrBYNKwItgOLpDfOdbP+RDzM60=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23b685 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=pR8HlTViKUemitO5yZcA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX6oLhQiTmriEf
 se5PGtyKTCwHCYT51NbAJwRwUbTUEFYnovHzABQMcukwfSO1V8xTh+BZNKFTyvURtyypB1FIRrX
 tE73tE6AYxUc79hDATiHsQTSdn8dRs0UDT7s2Bh959BuVUFX/18qtIpc3g/L6061QvW/rSLw8Jt
 EM3kEoknlhw8SzeVvb0WdZ6qwePaMqeKKjUDnmrV57TrT/YhcUyO83M0CIoXWxaYIbbb4/jFa5p
 cX82x4CfCGi6E0bgF1dm/mh2oL47kcqRF8hwZkhMKmAWXyT/yWTpTc6HSkE5aO2WcSJwyiltDuV
 kHCpqSO5e9S3X85JWruh6daFlu6+PHCO1micO94WbAEoKekbXDlY0FAyzVANhvD24JPk6SZ8Kqq
 JYH69BOX1waniuOrbxl/EKTW+jnXbnGx6BzskJ6Iu81z5AEQ3D6ubnlZK/jFhzdAzb+hbGPxCA0
 NHlLMlqa/UQC4DXuOPg==
X-Proofpoint-GUID: mtB2YSo7SgMuA-d8ooisLOo1-f5tyThX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170040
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

On 12/17/26 11:08 AM, Dmitry Baryshkov wrote:
> The string detection sets the test brightness through
> wled4_set_brightness(). On WLED5 that writes to unrelated registers and
> the detection runs with whatever brightness has been programmed before.
> 
> Use the per-version callback. A WLED5 brightness write also only takes
> effect once the module sync bit is toggled, which so far was done by
> wled_update_status() alone. Toggle it in wled5_set_brightness() instead,
> so that every caller of the callback gets the new value.
> 
> The detection runs at probe, before the brightness is read back, and
> restores a brightness of 0. wled5_set_brightness() raised any value
> below 0.1% to that limit, so the module would be left lit and the
> backlight registered with that brightness instead of the default one.
> Clamp only non-zero values, as wled4_set_brightness() does.
> 
> Fixes: 62a1d3f623ac ("backlight: qcom-wled: Add support for WLED5 peripheral that is present on PM8150L PMICs")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
