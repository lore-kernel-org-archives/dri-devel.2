Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 446FE606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 11:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lWtlPF1K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fWfSEy3x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A456B10F20F;
	Sat, 19 Dec 2026 11:21:25 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B5A4C10F1BB
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:21:14 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BJ6u4RW4062200
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:21:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 btu054LWzsccsi7roffo/nXJrUe+FX1Tubd5dsobE/o=; b=lWtlPF1KnCmW4w/m
 lqTVxvfMAl/yJOPvqNieLdCmHlRZcB0sCtVH0vyzx77ikkzCEOC5lB9uvoHUonvv
 9I/h0zZFYPTcTeKI/Rf5QCX3yMfyccAKvKcHG6TGTerSZeQfCSkTZqQvTqm2ul3u
 pxxT6PS7ce1WbqKX1ljBzDteiKPdwxeZnuESsieFYNdXAdkOhbQfe49KZlCTKaeP
 N/lbDfzsCtkpUvRVqX0g8rdiU0SAM6MeGWjfu+Af1ocRDxanOuqsa0ZcBoArGQFF
 CuJcx9Nke4iIr4yxOU2V0eBmFwPS0iBDSFnNRcBbsXGOSy+g6mAOTTGFK66kNBKc
 9oHmhw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj540rqh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:21:14 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-943fffbc5dbso66508985a.0
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 03:21:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797679273; x=1798284073;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=btu054LWzsccsi7roffo/nXJrUe+FX1Tubd5dsobE/o=;
 b=fWfSEy3xwX4iLni7zMrxy/QRWyBrI62zguFqHNDq483FxxnKDZjeBJJ/zgrfxTIw7Z
 DYerx0fAFrNK2R/gxsSaGO5Og3nmiRlS6y6tFURWR8wTi1E5u7+hdbIq7ggByBnY5P6f
 Y4dr8hWLz0UAOnjzwldLrBjgl+RzNa7cU2/bL9yFNDDDIPpzljX/HLUtfvlaid911V5Z
 n8A8oEYxIlpM0UJsFZoSMvajIweMgNq2vjLo7r9kEOsjTHfaebin0F0lttwNfWUZGOn8
 XqTlTKEY6/+pOMF0TGLjIiS3FCnZixtSzx/U97QGtiZxMQeq9Vp5iX/aDwh7ygwFaliv
 kumA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797679273; x=1798284073;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=btu054LWzsccsi7roffo/nXJrUe+FX1Tubd5dsobE/o=;
 b=hKFB3PTd9vazKSEaqP5V74iN1Nh1yOolkZm+dYUlC+tnu5KiwwlyBKD6ciatJ/eEEZ
 ZgbvjgwHJ1lsxSwYNE9rYBVWozVYO4JaIT65+MZgHP5UjgrT8mCy6sEtzxvO4nzMxtT/
 R1tlduZ8ls/7TaT1UK1L8IetoZYrIy+p5KWTD7WID7a3v1uLAFYg9Mg9UI09lLH2PLN6
 vusN552obIZffKDsHE63wei2GHR+Pn+XbucFTeK/4fP7XjzFepYaRhi5vz6gI5dpzitn
 +9OoV7xCiZ4HmzPl6PtE7xuyBmEYF1lop5Ng7SuLNcTA6VWFV61DgfwB5S6bd4GG64wQ
 metg==
X-Forwarded-Encrypted: i=1;
 AL+hErHPUIOP9appOttjFenpxrDEONl/j/mvCtKvh393Z8nblv6v12LvHldps+G0GjLWkv4+FL4EFZxVNuA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHILNgodqqlT6RDPHJnElC0lFt/SRf51skXnfrQBDtAWgtm5xSA
 2My4RGsOXJQrSmGvzyLQk780yvAiA6ykTZPEpRm6qkdPNxskLv5lFr+msupys9BvfkXJG8qeF5A
 1XX4v9J0cqE4PBRcn7tyfAswwHjNVBZNfkkiLdtfmdEX34aZ8xwqTcNSw+e9a/D0EJZOSKvQ=
X-Gm-Gg: AZFdTZeKpgYzxq2JFLDznsENRTUXT/L/sGNGbhjyS2D9qeqZ5NtfaEVyNHWgev3EgGd
 nqvyniK+XvgUU2HaS4m+aloMo+SmdfMy751hykltgLb3nHorMHpnaqfpyCap+N+YQemRWPBxumV
 IeEmaBPzrOD1/ZSQ1nBx9PuMzgNPcmzgAIpO+8j88+dJ5kjnc8TDltnB7Er4FgEACkQ0exlzrlW
 D6Xo4e1lu+WNTcZxkq8Rv8jcb5nCcWydeUqvjReXFAxIHkILS5PWAoyJusrn36yZL0UlgowAiav
 f2nd8UWIN5mi8c8UK+x5mdcR8r7AE4FFbl8M9mpI4AhRvPQk64//WVEua9kHi6bhAPbuLkUhB4c
 KrHeACkjueD1VCJduRRt+TSVg6LkSaGwa93wYIDFtwbRd5tpeEQ24jiS08wKcsB6woZ4P6m7Wjf
 0ae+JZoA==
X-Received: by 2002:a05:620a:a996:10b0:94c:b6e3:da79 with SMTP id
 af79cd13be357-951d70c2667mr220962585a.0.1797679273306; 
 Sat, 19 Dec 2026 03:21:13 -0800 (PST)
X-Received: by 2002:a05:620a:a996:10b0:94c:b6e3:da79 with SMTP id
 af79cd13be357-951d70c2667mr220951785a.0.1797679272370; 
 Sat, 19 Dec 2026 03:21:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a440391sm34062866b.3.2026.12.19.03.21.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 19 Dec 2026 03:21:10 -0800 (PST)
Message-ID: <01330752-de5a-4a4a-80cc-eee784a79ada@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:21:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 11/70] soc: qcom: smem: add a helper to read the SoC
 version
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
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
 Yassine Oudjana <y.oudjana@protonmail.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org,
 Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-11-34de6f321794@oss.qualcomm.com>
 <de37765f-3436-4a2c-a708-01853d0fccaf@oss.qualcomm.com>
 <chshojjdefsvvgy46inisjodfermv6giyb4pcs5wsy7v7ormx6@bjrej37zexvf>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <chshojjdefsvvgy46inisjodfermv6giyb4pcs5wsy7v7ormx6@bjrej37zexvf>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfXyc7hWe4LmrCy
 pILI+EjQqx7eBbsa8cK+jsjDUc+yaePX80OH7cBMwRLqK/cJFiPeADqQex7DAsRaFO7mXoVERij
 cIfm8mIJvQlUVny7GG8f2UVgrHqwdqsHdK/ZvGLR08i+wt0DblomIIjDw5Cu9Zm39h/hzYxUIiA
 oaU24Vp1s7CUwc7oxgBDdrdJMVXBcSDNkVdb38ztj6h6rODwtToXJoUk1Y6EZUEgYV/VY7vkwHD
 dUgKKogsoGij4GRFWKZHIJ6Iy5bUHq+DM1BvcHODzXYVIxMWYarTyxb9kYT7zTsjmwJO2TY3XZp
 uHP4gLOFw0zIVP9SnGS5cX+zzyw80altuloLad5GamH6fMKaGiNwmTbOcCU37KHsKrrzWCTjPuJ
 /PLPSG2TjXTL2LU30Z5MBBL2z9ey4P79oFSKyZaZ+AbgZKr0Q1UPz9VvcD/kRqyTCYii0xEMSkE
 W6FkxZwft5WkHTwMnRw==
X-Proofpoint-ORIG-GUID: Amd4q708Nqy8N4okaXnyO850j3WeyuTc
X-Proofpoint-GUID: Amd4q708Nqy8N4okaXnyO850j3WeyuTc
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b2668aa cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=hIxHOQqClWfih5GIPX0A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfXwHz48bZS9d41
 Dq+Ya6FYDP5z/876ZLj+bIJ4yx0FcJFUB4nUCYBMIulLKgMMERhRwN2HkjeBLx2Ss5kzlPhjuZY
 rTG/FrFCWHLLovIKWWn3xZhE7nN/Se0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045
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

On 12/19/26 12:19 PM, Dmitry Baryshkov wrote:
> On Sat, Dec 19, 2026 at 11:52:18AM +0100, Konrad Dybcio wrote:
>> On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
>>> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>>>
>>> Drivers can read the SoC ID from SMEM, but not its version, even though
>>> some SoC revisions need different tuning data, as MSM8996 v3.0 and v3.1
>>
>> I believe 3.0 is pre-relase and we can drop this
> 
> I didn't really care about v1/v2, but I don't remember if v3.0 was
> something used in wild or not.

I'm fairly sure it wasn't. Run through your devices and I'll run
through mine next week (or after Christmas?)

Konrad
