Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873A4606A331
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7MVPs/y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WPfO42pi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03C1711354C;
	Fri, 18 Dec 2026 10:09:40 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E8FB611354A
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:09:19 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI7Ptp12852082
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:09:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 B9fylXgBOvzQ3auvFexX/3LRAk1s/3gbajfF2Uzk+zk=; b=F7MVPs/yJ0P72E1p
 R+IAp4+hvL4wnM6W147wbOza59iTw9ajAU1eCAZ377A/dJwGdrjtZa5N9X0VFyt6
 jM4i5xSeXaC31BdB1+tuZhNaJpL0P3IuToYYJk1hBEylafPmngrIfjyW1U46bh9n
 RKUoNclMox6hUyoQnbNSHaPLsYLcmD6FGIlefKlGQq+D8syyriyPfnXRPZZm5fsc
 aN4zwAgjFSJd3g2N8jToEZNMVwUN7nOAsTO9OEgd+VvgIuT6gcIaCXbzYnh2L5Jd
 4XAXb+gbDhxV0wlaEgtTDsIdpRtbma2mCVExjVX0sqx9bsuoePZPqPtTQJSCxV4G
 XPOq9g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8vyu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:09:18 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b41aa2b9a8so1324188a91.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 02:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797588558; x=1798193358;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=B9fylXgBOvzQ3auvFexX/3LRAk1s/3gbajfF2Uzk+zk=;
 b=WPfO42piPqJZEc+WFPH9+yhpu1w9dWCilpuWIwMIQQZ0e3/fYhIfKcCRVOKP3Bzj2O
 CRhbbqVbOFd34RMf33uBeoxfWliJxRfz7SDQcqj8lIN5qyO8csXte6GXkDB1tiK5o205
 bCgPmsmt7S+wClTDmKISAbZoAEPRlxza81fn5F7Ce2AG4aGxQFgw1RFJSVwrh0I+1Idw
 sXieHkZe0Dhc9U7D+fe4wNoLXsmgZrEbDF0L13ZlZHvwEghVqgMC090O4VbexHsVFF0Z
 ftrJOzDAISM6kbdHXWIX1IC+0sn39bt+WIwrrGYdk2a+bTXv9sjOT8fzfeCZmvV+THDX
 nw/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797588558; x=1798193358;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=B9fylXgBOvzQ3auvFexX/3LRAk1s/3gbajfF2Uzk+zk=;
 b=FnXqyu2ZbITCaSz2DFdzNgSRNkuzm+1KFjQ1I/5CdgfeZ5mGglPHQ0V8uSBVmWtQQu
 u02GWAlc0T81+vhsoFnbZlfvJwtLY0tLlPSgcf+2irSAd1+rrxDSVxoyZZiD1JThU0K7
 vuo5tlUobq2vsT9AovEWF8aRfmaR/255yZzVWwKnh5neisSnw1ICvTnuSknxpx3vvUjg
 WfuSzU/jBBCQ2Zyo1tZNE1WSq7CMs7MuBLZ7vQTRM5Wr4XaA9DYzBVlI0MSCDijWgG/d
 nMqP3xFKBht1AjpdGPRqZs7cNe1kM3R2ngwlKwiiQ/wGJcwhAyuCC0iMLmy1Df3NsJtZ
 OTNg==
X-Forwarded-Encrypted: i=1;
 AL+hErH6OYcpcqNQZUu1N5K/zLpjLqrZcSsoy64TcFBmOF1j6gxjUergH16hqesc+sM8U410Oxu2eqm9mSw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFXc9UC8h6qxJ5LfDWk1wfGRg2MyjzD2MtW5mGk+uvZMgV325K2
 IFGQPWciKaEDpyFyhE3ecwrc4eVCXn0E1QDZpxg4aO1FXDIqW0Rx8hzKsGwE0PuTAGrT0fqwSCr
 NF6H2LaUXwTZYy3xeF5IrZbAGMKX/GvFMmh0bLxtH0h8wFJBnjeHshp5+tmCvfN46b3bmbF4=
X-Gm-Gg: AZFdTZcOznFCyXYbhoKyzbfmUGTtRA1/xFwN/27ybR0A7yEMXvIogPqgJPPzpH5GF/Z
 fEHAxv4rZSt9r118iyFPdUNo3mqSCidtimnfqkyBmZXtA9jd3Zt9RRg7I5mQlffv5HOBAzNNSMw
 3f2gXZig9F3JrZfGfGCPFnZv0NcW5gZaRMUdDF1AvU5YhfuijvP6lUZfHtLL3eUpJGdPk3iRBs3
 W8yuxhW5a8qcd60vkXuuOH7vqiW2+BnDvz2ymvxXUJO0nTyDWHx7smjP9Y6EFIVy+EJKvbDJiKa
 tbv+5LkVcDP26FIPXFp7YcQpCCXCZ+GoA2DE7S239c3ilXs7PcoQr9BpSSnTE+KtuGyAMezDhEX
 MgrrvzuJ8eYTXc4L/xNckBEdivxrJFxIiT68C1OEiA9T9+4ftvRkqJ3KnWzNNCHoUSxPNNEjLoB
 js1E3GcaYaAa0=
X-Received: by 2002:a17:90b:1b0f:b0:3b4:a923:a4e1 with SMTP id
 98e67ed59e1d1-3b98f6dba37mr1205097a91.54.1797588557739; 
 Fri, 18 Dec 2026 02:09:17 -0800 (PST)
X-Received: by 2002:a17:90b:1b0f:b0:3b4:a923:a4e1 with SMTP id
 98e67ed59e1d1-3b98f6dba37mr1205062a91.54.1797588557190; 
 Fri, 18 Dec 2026 02:09:17 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351edd5csm21353378a91.8.2026.12.18.02.09.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 02:09:16 -0800 (PST)
Message-ID: <0ca1466b-825f-4895-9303-8ee28796e2a6@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:39:06 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 02/17] clk: qcom: Add Hawi GXCLKCTL support
To: Krzysztof Kozlowski <krzk@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
 <20261216-glistening-degu-of-agility-bddaab@quoll>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261216-glistening-degu-of-agility-bddaab@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: lP8iZuGaKokNjeRGmSqbJUj0pUKyRmpE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX4/11etxi0FXj
 hoWjf3ocnKAZs7czRy9BFlQubR/+vRZIM4sD+bQY+tn1oNTpcv5CALAqJGJKhfGYI8bFtGm7WrD
 yshaaZ3fi4jO7A1YO3AGGe5jPKm7u9E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX5IMcpjkLF0IK
 96THfiwpzA1ei9gToyPposqGNtNLiJklqKoBKO7UktuoixvMD7EZibJBFMPh//iCGZf7/Rrgl88
 4lJRsjG6oTjD+boxG9tPojOrHNZEXk1pD4pKypFvmxNlhdAmkOPXoqj589m7Ust9gxrPP0vmvpb
 Ydxn739vYmFmFH3HLLaxxyN7+660hb0EegVsQ+yZYZOVcOYpO0YaQha8KsQCvq6ApSFFhyUf63k
 Y5CzC9aMR/lQAtMORpTvlzb6Gm68v2fvmyJPEr1c50kO8udxNqFBVj2pdHNQBs0MevnQpU6jtR3
 ede4BimzGTLuqJeMdl4PAHNbHCu8KDnH8o6VyOmLyVPWSrrb49DKBUhZUVMpyYc3rlLgJidBrvG
 7w0gwlQrlPyXRo5/5QsHPWMrCiZD0xNVdkYAnZ5WrH65zNLHmFbzYnuEokxIhwhOBm0ywBFisEJ
 HSWAUcNNxB68Qg8ZM7Q==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25064e cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=DwYImlasanY5Y06nIlsA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: lP8iZuGaKokNjeRGmSqbJUj0pUKyRmpE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040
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



On 12/16/2026 2:34 PM, Krzysztof Kozlowski wrote:
> On Tue, Dec 15, 2026 at 07:00:27PM +0530, Akhil P Oommen wrote:
>> From: Taniya Das <taniya.das@oss.qualcomm.com>
>>
>> Hawi GXCLKCTL has an additional GX Malu power domain at a different
>> register offset from the Kaanapali controller. Select the Hawi-specific
>> descriptor for its compatible and register both of its power domains so
>> consumers can control GX and GX Malu independently.
>>
>> Fixes: 96352d319e81 ("clk: qcom: Add support for Hawi GPUCC")
> 
> Missing feature is not a fix, since this did not have to be complete
> since beginning.
> 
> Drop or explain what is the bug being fixed.
> 
> Also, I see no reasons based on this patch why compatibility with
> Kaanapali is being dropped.
> 
> Combined with previous commit which also is marked as fixes and other
> patches recently, I have impression you push things to stable which are
> not fixes. Don't.
> 
> Or please explain EXACTLY user visible impact of this bug.
> 
My bad, I will remove the fixes and keep it as a feature.

-- 
Thanks,
Taniya Das

