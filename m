Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 321CE606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 09:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DZNqX9Rq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ElBieFCv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 987F610F0F2;
	Mon,  7 Dec 2026 09:20:51 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E71910E46A
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 09:20:40 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B76ju1M1026181
 for <dri-devel@lists.freedesktop.org>; Mon, 7 Dec 2026 09:20:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 pzPKVX4uGKhv3TuTm/BwuZZ7P7YjfZPzxEJKnZGLQa0=; b=DZNqX9RqN5mx1iha
 WDuaJN6f5CgQdiZGftms8zOrJr/ekj6jSMYhC6idHpEHntAn3jQW2tASjD+gWR8U
 LjmAH1I1Nob4oifk1t2EAzqgrV13/XvSoIjPmD5J+NcNguW+lEYAAMWC2ifCAYKj
 EPYqTnAqDeilobeMBUZcpSNIWOipUsjPe/L5g1ZwdsTREFatsdHmKfgqPU6Xp5d5
 9W0qle/X1nDliPfQklZU+M4IqP8WxByrC6jqa+KVi2QbYNyhYr/kDNNXo9M+bBWy
 3gFPevfYt909CxLB2sRGTm5W1Z4ehpWf57TB3lU73W0nLlJBmnatRKPfVVa82g8Y
 P1pztg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshpmx9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 09:20:39 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f0329e57eeso30337105ad.3
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 01:20:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796635239; x=1797240039;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=pzPKVX4uGKhv3TuTm/BwuZZ7P7YjfZPzxEJKnZGLQa0=;
 b=ElBieFCvlZV2Q1IBKS2Vm7zAJvdFqNU2ofc3K+LdGXeCRJ5CanYxQw1RWW93HCAj7g
 Typu27lJynjMfuO9LLZD74rEOXULUglb6fXL6npVn1IMfCiztTGEvpyiz2WOnPJfSwoz
 ECxnh6EUOoKu/oiR2otohyKmQKYZkizlcI1lrPoW70SIKu9JnG0OEj7G+zhmpa5v8ByP
 ELhxzmGJ98AA3CdafV+oh19hNBTL9LnX7YVHjX62X5p12ubn/sGwpdRM1YK1aqYOGPWa
 n/IfbL3Gh3Vju+ZDtF5R/VfOZOH/mWPIZSust4InIzB3LatJolfB1ECGIy82FlDCabW+
 Qaug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796635239; x=1797240039;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pzPKVX4uGKhv3TuTm/BwuZZ7P7YjfZPzxEJKnZGLQa0=;
 b=SOEy6BRPBJtvdbWJV96PYR5U02Q9ocGYPoaA71p5YhOHZHJ+GKPPA09zfCiluQfF/2
 wsdu6GESUEdt6YoHMOSg9Xw8PfJXXnEnf8cA/qdytMlzzu2amtPZitqCKg41/5O5EsvY
 1hOsflevqS3oLa0YWcK+M6XR16d0h/71kwxzuWWJEg2Q5S6L1jRcdv6Q/GRrDKa1g3TD
 BN2kHGZ+YV6fNv1F9jhSmfU12+IPnHIynaiaEGVMbaG1a9H+qYV87ZHLOsmktCH1tY/8
 B3o2L7FQFmGmLTSXotoG+Dh39F981unp/ayk+5IvVVpEkO/PuHh4NBu0nvpLnz8QAmOr
 sQ1w==
X-Gm-Message-State: AB4q+uEDrvOqmPgN6HQBLAh2epXrbblRpfxq4/lxSW56QnXWBqsmYwK0
 1EZxDxh+ft8NGm2vWJ8+6zmf33WjGPXBNsRU7AT9rUwD+0IZ5hZNmt7YaisyrVB+YYijfPAQVdk
 ZprVoLfqJEEQMT9YwmkIxaQIBPVNQ3z/HIcWt4dZ3EY4XcFyF4TkaYRMdZSfmNCBN3d8DrFk=
X-Gm-Gg: AZFdTZdCgmshLTuTNA5uQ235IKa9TsjWzVyX4SfACUABMaj6MTCMOb8pkyZu7vXuQ0H
 K8XgNrLOJ7Vi89vSrfuvi8BWfc6bP2XXVUf80b4IvTxjuMkp1JW7xeqB9LocD1mOJTsXIBwpRYl
 aR4PT39Ya0o8TQ+AR3v5QQyVYu/w+gD67sJwFmeMSG+7RMWXCJ94yRBhWmsnXi0KvJldmmrZwx5
 JcLSKyXMvNubf2bj456QPVKo8TRTgngYuKKfYAiyuK7N1j2PK9Hkt7czkq7gcidjmC07y9dCzXD
 70AWhcUJ8s/AwOnt1vn/THsXv12JzeT/GQhGLWLXInbDPyheaAP1zdBM/5wioPlXLXQfSXqZS9V
 rnnLAxnL7NjW1Un8HkXAzcOXPF2MS9OHgYBqQ7eHPwmN2nj+K6K2LkbeMSn0YG89EwgB+LsjG6w
 F2nrpYjEUYTGUDa3lQRJ15qYWA2SPIWQZvVw==
X-Received: by 2002:a17:902:ec8c:b0:2f0:4fa1:9661 with SMTP id
 d9443c01a7336-2f1ba12d51dmr96575575ad.18.1796635238841; 
 Mon, 07 Dec 2026 01:20:38 -0800 (PST)
X-Received: by 2002:a17:902:ec8c:b0:2f0:4fa1:9661 with SMTP id
 d9443c01a7336-2f1ba12d51dmr96575345ad.18.1796635238384; 
 Mon, 07 Dec 2026 01:20:38 -0800 (PST)
Received: from [192.168.2.85] (mx-ll-171.5.52-41.dynamic.3bb.co.th.
 [171.5.52.41]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b798d2efsm45468345ad.73.2026.12.07.01.20.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 01:20:38 -0800 (PST)
Message-ID: <a0118a44-b1c3-4539-9107-6cd8247c4c4b@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:20:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/8] drm/msm/hdmi: Add HDMI for Eliza SoC
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-5-844fad3d958d@oss.qualcomm.com>
 <sashiko-outbox-253356@kernel.org>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-253356@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX+qtv97Q7f4xs
 IC51czSgzXAXbkR7LCpMuSz4zzkk07ucP4kkSMXg9vnMLqWHi5EjSDnJIpbFmj4OazXnRQVwUOE
 DJnat1vvg5GO1urrGcmObyfpC4GNXeA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX8qBnJNm099kx
 fIwnDHCzut43GXeSRr1Ws1xeO82sjQcj7qqjSX3zuLi1mFbmrZlvdYI6dLMV9wmoF+g3fcYtyWy
 YQOtQ5AA8MoUnIgOXsojD8t1AM1W3Ctx1W6UF5STzL3BmJAsYCiW2f6AuHGfy0rVkrsVjZvEXWI
 1nptAoTLtOVSt3RCVkI8djC5d9muYHd9hoRiUvnGzTbOA5m18RDNdWp5BIU0iqryVYHhDbrHyL9
 nl4suVMk9swMO7bUMrBNlNouz7gn22ewJZmLXexUbc5NO6FPg2QPuVfD6FjXiZ+7eT9bPMFu+iv
 ugjVLfNe3BJShtlUd7gKZC+3Ec/XGPyIV2vGG/we23YebH7ngi35Sojq2QK2awY/hXPT8wsThYt
 /EH7kQ+tPfDZbd9D7s7pHH0XOHbSPrNY7R1WFofcnZTHkIDbrSNHGwY7DkwnBRUHM+pqs4mkft8
 ngqRSMciAoaFVcKXyeA==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b167a67 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=bnVPhv4hEBaIJJHQna8A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: ZNS6NWQC26ksZVIYQ-tJtQ7a5dj2Y-zn
X-Proofpoint-GUID: ZNS6NWQC26ksZVIYQ-tJtQ7a5dj2Y-zn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070026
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

On 07/12/2026 06:26, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 8 potential
> issues to consider:
> - [High] drm/msm/hdmi: phy_iface_clk rate conflicts with read-only Eliza
>   divider
> - [Medium] drm/msm/hdmi: mishandled negative dev_pm_opp_get_opp_count()
>   return
> - [Medium] drm/msm/hdmi: unlocked hdmi->power_on read and PHY/clk race
>   in mode check
> - [Medium] drm/msm/hdmi: clk_round_rate() skipped when hdmi->power_on is
>   false
> - [Medium] drm/msm/hdmi: OPP vote leaked on clk_prepare_enable() failure
> - [Medium] drm/msm/hdmi: unbalanced clk_disable_unprepare() in
>   atomic_post_disable()
> - [Low] drm/msm/hdmi: incomplete commit message and mixed DPU1/HDMI
>   changes
> - [Low] drm/msm/hdmi: unused pll field added to struct hdmi_phy
> --

Ack on all, except pre-existing lack of return value for
msm_hdmi_bridge_atomic_pre_enable().


Best regards,
Krzysztof
