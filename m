Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B5D606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C5n2Prts;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cpXFz/Ml
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E348112141;
	Tue, 15 Dec 2026 17:29:14 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B9AA111212B
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:29:02 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFGwVUC604367
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:29:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 QJDW6rpwrs7+fztJ3v07YSk0eIrjHRciV2lRtOisNrQ=; b=C5n2PrtsAZ43y8q8
 KS51piEd/98JIBaWJbolfYnMqtdY0UBgYsu8Pdg26xd5k7wNnRQjssPy/AOuqQqM
 DJLvp96VUm6R4MlBrwCqhPhj44bUkoHdbGoQVzCKVw0xa95T8fOFf6v8JLGPkgIi
 MKgHo5Ub4+ypzToVVqUEJbnK58aSKQvmr+zm2MHCqLHmJ80z2XC9rVvNu2ehMnQA
 jtwwKFn4R7yWH7ueO6l/+rVYfleAU4FUHddG8RxSBFnnfttg+4Ya8U7Uf6Gk0Q8v
 A4465H8tHXSa07oHu+XmWt3+bbO7WwD1beOagjSq8slHGjEDz8H5XuxV8X7jbvj4
 dsZodQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd53jck-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:29:01 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b60de2726bso1321441a91.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:29:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797355741; x=1797960541;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=QJDW6rpwrs7+fztJ3v07YSk0eIrjHRciV2lRtOisNrQ=;
 b=cpXFz/MlcY4Do5gOQos8D5yftaH5jkfVngdHbZPOCZpvYndncGUv2aDKB4QMX8R8C9
 dazG/QOWG9OXj6ehu9mJG3+0Vf2wpBkBAzA80rqprtS6ISRe2Yy86oKTfbRaQ6UKW6+w
 lFFQfBXL9XbPvEt+0y/Xk3woNdEeRMWT92rBy1n7o71vUvo4RsOIgEkZ90oJeU5pelpJ
 7DzP6gY9IACuq2Iv2jSaK3OfZUKNWiZDW4WlrC3OXkU8qlzCbl9aEYHv8TbuACArr2Tr
 wA3KrktyShO9p5na4mOlyyKQ9NT0hV0dpQv52oKQhzXRugwSCILYtF3j+d4rMyIOxwxQ
 28/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797355741; x=1797960541;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QJDW6rpwrs7+fztJ3v07YSk0eIrjHRciV2lRtOisNrQ=;
 b=iWnGq8u4MCi7s/kydhB3lsPN0i0pflMoGjQ1isNiULowuYfGtANcTpd3cWwIF99a6V
 YvVh5wK91ylQ4Nytm9OGplOb8Gm7huQ5tuoA/bAqW8CELus2FNn49pSJT6a3xjxzqpq9
 egZ5QwclxvjzcfL/8NbR4c8dkbJpS85o95vBXGpqBdksy+5Ed1NrQkK5NtcfegtZMIE1
 AaqPO6DxO4JTqnQtV3XHEoOIx9sutfgzOUdG0ftK5TiAFNkCi1tZwrLNC/Zmgd+9sS5r
 0i2phGfYNO04SNUnqKfl36Lwi+YBTDZ7vseIjtofLo6RNa7+7ZpAq2tYzWj7qo2C1+Gm
 XVrA==
X-Forwarded-Encrypted: i=1;
 AL+hErGb9zeueffe2fTRqvJHYWlTpk9nRJ+qupQlSEYYtNh0x8NFvyxe6TwdRvM170DNyOZUnSPbv8vQv9M=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGg6bimouDYw/qv38/qBqCDv0GiGuy9UEW5kT16C5UxmvPcA5Th
 dLC/EoMcbOo9snwDPPr/60dYhxL5yx5pxaj1bn+Uvdzj+U790UGo+Doq/uOcoaSS3AsOKE0Rzus
 DufqH+nR82XkdriMomaLXsmonJigSoFfW2idHExo+VnM2LBLRNanwjscsIQxwSsqHiAsDy9wCDK
 zOUSg=
X-Gm-Gg: AZFdTZdj78A5kMnMoA96e6fgxHDN2HFj5YDrVtSQp4wgBQYfGuEQWMK++XALg16/fsX
 FKEsLgBI3aK4bqdvv+hg+oR9M9bRZVEx9bJVW+jvEBB6+dx8I3GTlY4F2x18zI64xYATsMNq66N
 2c/LvWCF8w4+MvLu7ca5HHx+M9taR8iM7+QJ7+0Cxzwh/eeXix5bI5d08GuFPgUNdTE0azGL1E2
 1GEovcP/8s3cZoNU6Kp3LVEp48se1UM8fUUdhTb4tyJNmxl7nJedlcp/YZzn8+pGfQ1LM2yEdLk
 2svzeV5Ax0Kehb++W4yOfkR3vauUvxEDif4mSlvWErnp+H1G4f2LPXxmIeicwTH5cgQJwqs+pYF
 iJcsVqGnKaTKkdfyvno0rkXHsjly7zHwPnRehxS8gYYyql6EPDhOBZNJrmXwu4IKSeeUKHOhZ
X-Received: by 2002:a17:90b:3811:b0:3b4:d22:8601 with SMTP id
 98e67ed59e1d1-3b94606407bmr182393a91.23.1797355740748; 
 Tue, 15 Dec 2026 09:29:00 -0800 (PST)
X-Received: by 2002:a17:90b:3811:b0:3b4:d22:8601 with SMTP id
 98e67ed59e1d1-3b94606407bmr182360a91.23.1797355740237; 
 Tue, 15 Dec 2026 09:29:00 -0800 (PST)
Received: from [192.168.1.8] ([106.222.230.249])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934b95e13sm4975761a91.5.2026.12.15.09.28.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 09:28:59 -0800 (PST)
Message-ID: <01c9bf66-8432-4a03-8e2d-0c80c18c75b6@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 22:58:52 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/8] drm/msm: Attach a driver to GMU
To: David Heidelberg <david@ixit.cz>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Akisaira <akisaira@outlook.com>, Vladyslav Tymoshchuk <tvlad744@gmail.com>,
 Val Packett <val@packett.cool>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Haitao Xu <haitao.xu@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Neil Armstrong <neil.armstrong@linaro.org>, Ulf Hansson <ulfh@kernel.org>
References: <20261030-gmu-sync-state-fix-v2-0-89d3082d97af@oss.qualcomm.com>
 <41535113-49b2-472c-9c30-8f5be7f0d1a0@ixit.cz>
Content-Language: en-US
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
In-Reply-To: <41535113-49b2-472c-9c30-8f5be7f0d1a0@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2178dd cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=f++Us0xmM+pDq51OIwjOMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=e5mUnYsNAAAA:8 a=EUspDBNiAAAA:8 a=ahFRWbyPGYKrv9J25gcA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OSBTYWx0ZWRfXzEEuYQ+Uk4xz
 NZQgUPPkHrYsblBCMsQ4CU694jfs2h2PJihd7z7AvE5tUxs2TWJvJ14XENL7KBckng7I+DUkGMn
 /+HVhupRsX1YdAlj7J0IgJe9Nh/5JEPTwcPhakd3rf/xUKJynUH/NvQxuvE6zwxshnY7TBs49qN
 vAfHMOd/2Y+oCVtkHbgzYA2FqdXqj9p4L9njnZ6BL7kKaCz0LiRiSi32lIjLMRTCp4Pb85O0/Ba
 9tRn5sZ235EkN5wnbktN+KWf91UZn1T6pCKIdq3Jcy/WvjsohGg2fmnRWBcjTAF7M8sbEiPDOBi
 NanG872ID/jqrekT8ZXtTNr0k+u039Lr+v7kE0OeIVtFd0/ZO55vMJEH2kQbkgBPWZ2yAeuKuFg
 FeCskUTawzPWwpnzwVC4D0V4sK9tju7p7diNFaSJYrqOP97Wgy3ucJEDcEl50bCC14oi1YFl4p1
 sc6val1eX1HCTTyGT5g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OSBTYWx0ZWRfX6OSiGL+6jR8O
 uIkYQDySz3/8iB6AimcCuU2iILegtMNjnB29RjuW6H7BxsUDGZA614xomGRSiC54g6Bn0pHAQRf
 h/DY/y/ydAwUpsJauIgG8J9573zGDJk=
X-Proofpoint-ORIG-GUID: BQTqL4ocl08r5TQEFhDfX9K9hgFkuw_Y
X-Proofpoint-GUID: BQTqL4ocl08r5TQEFhDfX9K9hgFkuw_Y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150069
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



On 12/15/2026 10:01 PM, David Heidelberg wrote:
> On 30/10/2026 18:09, Akhil P Oommen wrote:
>> With the introduction of sync_state in the genpd framework, any consumer
>> device of GCC and GPUCC which is not bound to a driver will result in
>> bootup warnings like below:
>>
>> [   24.362666] gcc-kaanapali 100000.clock-controller: sync_state() pending due to 3d37000.gmu
>> [   24.371210] gxclkctl-kaanapali 3d64000.clock-controller: sync_state() pending due to 3d37000.gmu
>> [   24.380268] gpucc-kaanapali 3d90000.clock-controller: sync_state() pending due to 3d37000.gmu
>>
>> To silence these warnings and also to have a proper state in driver core,
>> attach a driver to the GMU and set it up as a component device for the drm
>> master device.
>>
>> The first few patches are preparatory fixes. And the later patches
>> introduces a driver for GMU device and a couple of minor refactors.
>>
>> I have ignored most of the T-b/R-b tags as there is significant code
>> churn in v2 when compared to v1.
>>
>> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
>> ---
> Heya Akhil,
> 
> Thanks again for the fixes. In the end, I applied the whole series on top of 7.4-rc7 (previously had only the 1st patch), and so far it works well.
> 
> Tested-by: David Heidelberg <david@ixit.cz>  # sdm845 (Pixel 3)
> 
> Is there a chance v3 arrives before Linux 7.4.1?

Thanks for testing.

Rob has already picked this series into msm-next:
https://gitlab.freedesktop.org/drm/msm/-/commit/0d5461dd40f021eaec452876838a3caa440d738d

-Akhil.

> 
> Thank you
> David

