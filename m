Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81BD1606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 17:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E1caJ06g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ko+GmDNw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DAC1510E885;
	Thu, 24 Dec 2026 17:20:32 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0705310E885
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 17:20:21 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BOGQBL4018021
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 17:20:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:date:from:in-reply-to:message-id:references:subject:to; s=
 qcppdkim1; bh=0vIzLZzqYACvCuiFA/7YndOKiKOvXh3TR9vlHhVcueY=; b=E1
 caJ06gZZ0AcCmFz7nMDoOCozFeV1mSvqqCnNvqXoVXtcJ6aLpGXqM8fapq2pbquD
 /cEilR+3xxTVIaFh8/TVULHgHPW7vJUwuNULeKEhcgfIvOHx4LSuprRxqlraFGkT
 ze3Pm9q7SOd7vdU2JXtaf7ct8ZMlOzAjMMD/OW0HjGVdnBzTbvV0071vf1y/tzd+
 /QCn/0GlPAjx348QLr38qOrptG3krAzBPJOBwbbUTMaMuy113fpqIQTpVhPIpLIM
 XaZ2w8+MkYAbShRGuJYq/EZEhIrm0TTL32WFFSOVIn6lLj3XJceepT2SfNpnqmen
 LAJJ7KpdsdWTrr8sQRjQ==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com
 [209.85.128.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrd4bw2s0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 17:20:21 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id
 00721157ae682-8b8e513e3ffso45292517b3.3
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 09:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798132820; x=1798737620;
 darn=lists.freedesktop.org; 
 h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=0vIzLZzqYACvCuiFA/7YndOKiKOvXh3TR9vlHhVcueY=;
 b=ko+GmDNwqFDcasEGnJG9D9XNjT2OfMtQpEZfvYKoRwzfXoocmiw97cem7ccxSTgs+u
 vdVl0L9k0aoMkdcvN2EpkVqKDp/9GjFiRyVLYZwz9a3KTQcvkyj7c7p/hnSpH56amk46
 R1/pm3E7rnQnGunnJhAR+3OpsHeowGvYxrHBHMIMR3DUuRNn5S8ZOtfda7ZGRCWkwlm2
 EPY0CEShRkJRsrkw77RdpEovs3btdJchvjY165lRal3FTJRNg3DKWeMUkiFbikZLPSvM
 bDiY1+02YS++GATZJN4jVmNKyYk9JoP1LQEwPDY/T0tTB8g1gilT5yUXNEAMaeMsXAuL
 Bzag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798132820; x=1798737620;
 h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0vIzLZzqYACvCuiFA/7YndOKiKOvXh3TR9vlHhVcueY=;
 b=Ibb7FCDmVEZpAVSPaF499x7lQKUcMslG+qn8YI1xFgTcb7/UgDEqsxtRpWTLlQ9ppD
 t+lPzp3OLMTPVei8r39GRwxls5GqzI+BY7IC326KgSIoZ83LNh8KFZZU26gZ6h8FZG32
 XAZGkt6PTbmMgmtaW/pnF+ZjbdxgxcShuYuWjfFNrWUU0+7TbT1YaUYP44fq03mgAV0n
 mXjeXSBQMjsMgxIayuQSyq1rgO68lv9HuwbO0BYrJv89I/tWvY5HA63xp6mlF5NFD5/r
 +QgAfj2eJdo3lRHaXPCK/66fyWz5k8QOdbn1a3Z1IiZp727Q1kpDoihIEUFcSL89GWpM
 y4kg==
X-Forwarded-Encrypted: i=1;
 AL+hErFFBC+iZtZQoJ0o0DVwWfHL6+kmi2n+jszKOh+SZJcQhs1Mg+smwvsUay60GDllmG6fqwg4q5wEDsg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEh3KFNsxHsMuwgYcwsqO1Qo76QodxlHfwzc+DZKZOVuIYCuQnQ
 9hAqJStTkncA7pqAcucrJic7PHLi4Q1dVCr7NzopAke6mtrrU+sZSiNz4vZooPz6GERUlj2yjU6
 4dFj8kRV/9CIPP+2UkWXqIF4Ev1t4dO1Q7p7igqNarxbwHHEKOk7GSul4sxpTKM2zNB9vaJs=
X-Gm-Gg: AZFdTZe3bnZL9C0AjtQXZyOTL4aadQWf/6QNsOJ/CwOcUI8WQBAlUV4R4Zs8RzHlebW
 VwpCJ6kyc/ukchGdHslMM85kLEP2RqupT6vGlOjRXxvpzlnnLPzBopotR7QVA4HMStBt7t4/QtD
 Px729NQVkZLLNlhL0e0Dh3eBzQ2xej6rN62plEZ+qGnToA260Pn0PK8R0syxRXqLkkGLadzluKX
 6nSmxWIengwENnFJTuJTfabr0AqFhonmVVZj/HnHm/UXSZ37T95mgOAcr9AnA6IaYXfWInNWuEo
 wKdohM6uC/9B2/NDKkscOw7VaugwI2aSFX2xMRs8TnIaQ06JzXM0QJ+E5NpDn0wkr1vrHsZk9/X
 VJv7hQl/SyZ2/L4vwlVnYuEKa/2/lZpCv8O2Vl/jLNiY41+jfxQPLKYQf4qsZzA/a2dIo8QKMah
 EV+pP7pMC99RPKVI6LMAQt8anZf47ToaEuaI6dn9bbVghEdmiWVT7nP/M=
X-Received: by 2002:a05:690c:3509:b0:8b7:bff0:32d3 with SMTP id
 00721157ae682-8b919378fdamr29518847b3.66.1798132820270; 
 Thu, 24 Dec 2026 09:20:20 -0800 (PST)
X-Received: by 2002:a05:690c:3509:b0:8b7:bff0:32d3 with SMTP id
 00721157ae682-8b919378fdamr29518717b3.66.1798132819603; 
 Thu, 24 Dec 2026 09:20:19 -0800 (PST)
Received: from x2e.localdomain
 (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8e2e5c50csm78379737b3.10.2026.12.24.09.20.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 09:20:19 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Beat M. Liechti <beat@softbase.tech>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Zhongyuan Zhang <zhongyuan026@gmail.com>,
 Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org
Subject: Re: [PATCH v4 1/3] drm/msm/dpu: clear stale mixer state when
 reassigning CRTC resources
In-Reply-To: <20261224165507.17702-1-beat@softbase.tech>
References: <20261219-dpu-no-resource-swap-v3-v4-0-bc2ca86ca387@softbase.tech>
 <20261219-dpu-no-resource-swap-v3-v4-1-bc2ca86ca387@softbase.tech>
 <sashiko-outbox-279606@kernel.org>
 <20261219154003.33024-1-beat@softbase.tech>
 <179812256487.2039800.15463528572196046351@oss.qualcomm.com>
 <20261224165507.17702-1-beat@softbase.tech>
Date: Thu, 24 Dec 2026 12:20:17 -0500
Message-ID: <179813281734.3790443.12955561586567685657@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: UQQyIc2k137zdEOYohIis-B1FzW9yxlC
X-Proofpoint-GUID: UQQyIc2k137zdEOYohIis-B1FzW9yxlC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA2OCBTYWx0ZWRfX4Pj0dQuNfw0Y
 b23JQudF3dmYJuZLCyPLTTAukWOifkg9Dl5b630+F5yrDQeyS79ysznMi/BnNIPM1m1N3kVUIcY
 EwVrzCjR/ulN+Q3ui05K5OdVNnctXjg=
X-Authority-Analysis: v=2.4 cv=ANQlMPdo c=1 sm=1 tr=0 ts=6b2d5455 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=6jbKIeu7AAAA:8
 a=EUspDBNiAAAA:8 a=dscvWBlgtspDXjuWGysA:9 a=MFSWADHSvvjO3QEy5MdX:22
 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA2OCBTYWx0ZWRfXwvzd/Jd55yom
 GZmN8T+zOcboXr8ShFd62mbdda430RTaerFUEXhDjnXszR9q3TVTljS96nhDhV3mLxwIa6wDAAU
 zjYaQh4t0SIeR70ZBB6+lV7YbTn2m0Sfce0bb9vQ3RMILNxsR9W4R+UsHgiTqQ2KKAIwSLPPmoA
 qnKogHkmXIGwCpN+OZQU6HVcry7MTpyQGYO8HaQRBZZpuIE+zH6NpjresDou1v3dIkO/Wy8JRhI
 QDyMIl9oWFQMCBbJ44AFldXe0C/DXEbhC7mswdvPCsZCD8Tmo0Dh9XXOPBa2t/jkSJ8Kivcg++e
 4ii3JgwdHwKBm9krQgs4IR00nfVMAxxaHqxjldSAttglkbpBFEZs2l66rQVKXZWE65OY0guqycd
 MojVf09A5ZgYQ6ctOpyroK+Og89SeTbdIPCc/s9+dYgmJsFCOU05XA/z9mJiIsNMrzCryDcu1tc
 8kmN38ZPXU+jiBdIEdg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 malwarescore=0 phishscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240068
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

On Thu, Dec 24, 2026 at 05:55:07PM +0100, Beat M. Liechti wrote:
> [...]
> I have folded it into v5, including the check of all mixers in
> dpu_crtc_check_mode_changed(). It passes my tests on the T14s Gen 6
> (X1E78100), including the leftover color case that failed with v4.

Thanks for picking it up. One correction: my test kernel had other
display patches on top of v4. With only v4 on next-20261221, the same
CRTC still keeps the old gamma if it stays on [1]. If MDSS stays
powered, another CRTC gets it on plain next too [2], so v4 did not
introduce that. The gap in dpu_rm.c dates back to e47616df008b, in case
you want a Fixes tag for it.

> Is Suggested-by fine for you, or would you prefer Co-developed-by with
> your Signed-off-by? I will send v5 once I know.

Co-developed-by works for me:

Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>

> It would be great if you could test it on Eliza then.

Will do once it is out.

[1] https://lava.infra.foundries.io/scheduler/job/748590#L7571
[2] https://lava.infra.foundries.io/scheduler/job/748793#L4052

Tyler
