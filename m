Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6227F606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 05:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GuqCfgHz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SZi+z+vc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AAB7010E198;
	Fri, 25 Dec 2026 05:30:06 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 269C310E198
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 05:29:55 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BP41LTA3655027
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 05:29:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:date:from:in-reply-to:message-id:references:subject:to; s=
 qcppdkim1; bh=XaNMq2YeudOTWHf4wQJKiFl73vwEQber8qYuiM8lE9A=; b=Gu
 qCfgHz1DnajqOLCo5oBM4nDA7RsZUJYBbnmlclsVopeS1zAcza7A0h0ZZl7Kqk78
 na9LRk2LaMyczbATnaKFhfO8Eor2uQiUDRLC2d5RRKIW7xNSv4Vib+72hWyNwBtl
 uRoyMNGQbtBOiAV2bhDj5Rp7puSYbsYGE397sRgjYtCzR9ii+LIuGU8JOQ249Drj
 qGuqlKnTjSdZ98HHGguYBcsYh92xcxiunFCQi1T6OcAaRsdZu+f3IJOa9VTR3px8
 WiFahqXslcPaoldCjXdTPMBWjhrs7Sm8YE0ybloqxq03l8nHHu5aoFtY0KuUNQMU
 3C44ylp2MXAT667DXQ8Q==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com
 [74.125.224.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js86b99fb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 05:29:54 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id
 956f58d0204a3-68203cb4641so4971067d50.2
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 21:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798176594; x=1798781394;
 darn=lists.freedesktop.org; 
 h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=XaNMq2YeudOTWHf4wQJKiFl73vwEQber8qYuiM8lE9A=;
 b=SZi+z+vc5+qe6377NnfecOFsihXVOBPCMFRr2bDaEl+YaiVP4JWe1R25gtdrL9vP20
 UK8YVi+tlrcSxcFjFW4tG9vbofy97Sp04dLjPmVnpvRwPzsCEAiubkpkuRahi6CMfZlV
 OfbGzKkt5HabvN4Qja1xOecsEGA+W1BnF4HG71yhLNgp2CcGgK5jfLnBteBCQ0WBPtjx
 RQt93GqKvuhJmXYO/XIMtDhI1Nz0VGW4dgOCWAGKNhYirWY7zX1mMZcOqF9hx5b4CNGg
 QJc+cnlzABsrpF0X0mLGzNqg/Ni8KJ3WTWrwJ/klx47fdZRpaZfDoNvD/8UmtvM+1Dnq
 HYVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798176594; x=1798781394;
 h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XaNMq2YeudOTWHf4wQJKiFl73vwEQber8qYuiM8lE9A=;
 b=Ayxz32fNT81El2NryRvG5tJIBUun+/tbtfsqKTFyLgaEVIvgOOQBMYNZOpaYKHuQbB
 4XoN52WV/ipUW+BfgweKT0dJ/c07cM2RfoOTZ3oHdQLoRDd3NQgZkM47W9rbtHuTKiI6
 G2j3CjEdIqIpsgJp1Yro4Dl4B/4S1nQbQg7XMy2xlWf0dLODbIOyxdF5rRC2QKa4fLKm
 2+wrnpaItz/BaEkBq0wu0Mxy1D0T8totjZJA49XRAoXTHcaflqr75a+Eg925QE4O9mpV
 gyQGvezv+hTgUYOH+0kQzbUfMUphvCCb7NBZJWtnyfniQ0UIDZNdvH3K0YkMyInUVgg6
 xxIQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHmyC8MAlr3/pRJOT2i//qIuHTloIfoKJYMobZS+6D/703m6HJZSzQa/a0/CoN6xga+0ckmceA5T/U=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHLnMcyncVca4gDWRIFlEFkpawPQqDAzcCMBhnWUAAc2iZpUDju
 HFNjCtQCb5b2so5T6E6qa/meow/7CFEBjB+Oh3fYJLX+7vAHMzt+2wab+Ar3JgCTbkrVdZl3Jsq
 9ocEWMZYhajZrtoZESuQFjRXCXfdx88cwZgNxsAKCm/QgNygip+7edZ5LowSamyKIpSnhK+g=
X-Gm-Gg: AZFdTZdGmBCdyUaW9DzeEIr3zYB/VeNWAGhhN1z5oI2+Ycs/pSKeQKwycda6ylrff/d
 UHfSFWEskiDNv1euF2Jl0PlGukxxTIYtBMv2PofBQjSgwffQW6GAfRdMfzc6oQt1O59jBTFpi7D
 65sTlgBcjMQshbHJYDx9f9UHXENT2AKIODH91nNf1AVAdyie012rrLF8IaGUu0BSwzbCCy1yEzF
 jPrk3/tlyqBgk2zVrG2xL1yUmSzIZ5wLYxIJ3ri/Qsi6JrtOOxQFAsncy5f09w+5i3zYKd5vMAD
 AKr9Rn/rA4DWEB1zoiUX55548qHBw9kTqldbPUtDUTZsEP8Uzmtx1SKMZCRK3v05OJTZeNJt/iI
 ivbl6irjtdWqHkrJYUs7ob2wQkRta0Gb8DuTpEbX8l5wINbQd0zVfQVnenjL0QtLJHMkC6pSguG
 mI+ARBoX7V1FUHK12XKCgDKjtqMBBnuimgGRJXAzNI1WLns+qwb0iQJPI=
X-Received: by 2002:a05:690e:12cd:b0:682:418:4207 with SMTP id
 956f58d0204a3-6820eb44feemr4095914d50.51.1798176593644; 
 Thu, 24 Dec 2026 21:29:53 -0800 (PST)
X-Received: by 2002:a05:690e:12cd:b0:682:418:4207 with SMTP id
 956f58d0204a3-6820eb44feemr4095898d50.51.1798176593046; 
 Thu, 24 Dec 2026 21:29:53 -0800 (PST)
Received: from x2e.localdomain
 (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681ee1bb648sm7097036d50.12.2026.12.24.21.29.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 21:29:52 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Haritha S K <haritha.k@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 16/17] arm64: dts: qcom: maili: Add GPU cooling
In-Reply-To: <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 00:29:49 -0500
Message-ID: <179817658984.88008.7536500238491000394@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAyMSBTYWx0ZWRfX1TOgZUAPGO+s
 hTtdWyKvmPaPiy0f1gTYy63k09KCqAakIa4O2uhByKLnjTaikZQ9RrrHbmybnpEChk6nk7HDne7
 ZkTKfpNgDA+2M464hNuxlZXAFY40C1Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAyMSBTYWx0ZWRfX53F9oSihJOFI
 iS+qr+SqCr8OiRTnAklLFzxTdhP9cOEr9Iuf+i8MTdhPBZGwBzi7Cr5jg1MFWlSPAmqM6F+U1De
 hUzAM2N9/j4FDJfRNYx7ZakDDdND3emd2rffzsk+HsD0hR/RS976MF+ktr3XIdBrY5l4OypIKdd
 u/uX6CKdUpdvWcpcJ+FZ44lirKTE1tZvSIwKjramYzuTnH5UKAxSb1vIxxTz4KLIAF0stHgV1Q4
 Ad9zbHpMjqtOHCyikR6ihx1N9Z10AdRV0FhT+w2ApHS5T36ibqqBCqwgogi2eYkVucSDF7fn0Rr
 6yA06ZE8VIkxB6oKiZk5vDvB9ynM5EMi6wNIHrl5y3L0fWX33sSqvwUnVw7CWtWWQBBKzMCppmt
 vUtDZV3ZVIgTVxyoJw1nqR2b4GTOpgEJWFPzzctzQifJ/J1WEXfbYrFyb/gz7MARJHGqvsHUjMz
 pZ/HQrG/4PDVQ/Mowuw==
X-Proofpoint-ORIG-GUID: 647Y5daKzo9MDaqR98_iEDBTKM3WHcTo
X-Authority-Analysis: v=2.4 cv=Cr8q4X4D c=1 sm=1 tr=0 ts=6b2dff52 cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=6jbKIeu7AAAA:8
 a=EUspDBNiAAAA:8 a=fR5yhG-y66bDnAyuGj4A:9 a=nd2WpGr1bMy9NW-iytEl:22
 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-GUID: 647Y5daKzo9MDaqR98_iEDBTKM3WHcTo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 clxscore=1015 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250021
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

On Tue, Dec 15, 2026 at 07:00:41PM +0530, Akhil P Oommen wrote:
> [...]
> Unlike the CPU, the GPU does not throttle its speed
> automatically when it reaches high temperatures.

Without this the Maili MTP shuts down under GPU load [1], with it the
GPU throttles and the board stays up [2].

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com>

[1] https://lava.infra.foundries.io/scheduler/job/749763#L24303
[2] https://lava.infra.foundries.io/scheduler/job/750723#L2885
