Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C94606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MOLaSiRq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MHQVToj+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8958710F71D;
	Mon, 14 Dec 2026 15:10:29 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A1EE10F718
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:10:18 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEDk0AK1530210
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:10:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=; b=MOLaSiRqRvdgoVt8
 yMkMyKSUP4SE1eqhcjGi6a1Om53Gh+puC3EaUVTpSouO+JuVjaUEm/JxCmidRTLa
 brH3HxVshqcScjdpDARvHx8+JU7vKDxXGo7ywWBZHo7KcmlrjIDc7RvAd7GON/jM
 Fo8WAlLOSW+M6yUl2375ArjV+IhilQRKkAqctIXnAvL25Iba3ojl7ara6KZFtRv5
 P86NX8VtJDaOV/nuAeEHAuuAEp0ZXcmuskSngYtVuQAHcKnsiwjSZ4RoM2DrTeEd
 WMYaN5Ef2OCzq7eKBjXj7ZcbpjxCR8E2Y/3jGVxBmH4geiOT4BdJaoC4ceIag8ia
 8YJsWw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f8vtg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:10:17 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-30bcb065bfdso4957809eec.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797261016; x=1797865816;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=;
 b=MHQVToj+4nQO3tbSOcLNxyaiig2QCkMbLnCCz1m/dkpMWj+AsZGQ5piSQiXXKM3Yod
 myqUJ7H34C2pJccNX5nzBvtDYH+X3lTFD3ZJh0iDGCJTZsoLE52TZ7f4oDi2Iq/6JJ0l
 3Q2ERRk330h50GLXaT++/RyoQs3fG84nkDgS5eolMPdq06zBGxHkBlS9GIPfnUtNbDnS
 IK7OvYyCHju75duQtD57LH3gYokV4Vhc4y/csy/0eg/GIe3oqNyZ46SCRiTZmYtP9oNQ
 OZV/DeDggfj4+VSSDxK7ePqeaXJsCyINMpe3xZENIBb+/vO34RVzTrvHYDbuQtMIZk+3
 PquA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797261016; x=1797865816;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=;
 b=lOoX/CtZWVat0eLJugtqFudrnI/+5gZnlkgyKWe5BUWcF4KIBCtYP7rLRcOExsubbz
 5SvvKswZf2H4s5bxppU8l8YY2osGAi1gZlZ4LwtrmKffkAu7E62cflqe3X/wV+snJJ+S
 ztZZRRXJA/CmrHv+Ud0/yaV/VCOwsjCA5mIPYaOY02fRBKjBSmy9a4Q6Y9nLuD+hXno2
 gu8XDQLhmb6CV9SjbhFBU0GqCLbbzHwCfjPlnw2JmkLboad7OTGzHmJjjwhWQArV0J3X
 wLkJZr20ixA+qarl7cw+z0ZADaEODoKinPJl/aG4/PglvWViDjbAQGUhu0W7AEoX+M8b
 Au9A==
X-Forwarded-Encrypted: i=1;
 AL+hErFxBDTdRE5bH5ZbuDXFY5YUp2kUHsoxgbdoV2jc92hylI1f8Q/5rDIbXp8eVo5RxOKPB8LJa1PlHvM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFlqsgskMbKgknChu4NkOEcd97QnvXk711AtyLQa50nMQBzVS3p
 T59loL+TtVhWvzAS7lAh+rNA//OITpY21NXx2AqobGsF0F4ALsabXd3w7NeVblKeWOMFc/3k9sx
 pSpPqk903P46EsnGfNSf4Olyfw/bEROge9+OoRSBKI/0BjGs/BGTsZYAw8w2pQI94CV4hk0Q=
X-Gm-Gg: AZFdTZdB95DnNKvfOb0/1abc67XC/iPMnhze1EsJjtvN0q2D2za2IoRjNaZPlxQ2ae/
 wFnmqX+afa6aMJCHpVMjdgkio6zkmlkW4qlov+B65THtVOyAXjQ8/4GxSYeuOqjOOFOqtGtY/em
 8zOrxqoQ0Q4G+Yt4Hnai9T1c22o1pKAWfjrcdLqXoy2rNb1HDZ0OGJe3CJdVh8cqefepFES+geF
 KM3RVDM2bbNDA3MHGzfVOcu+18TqJRc5g1XO8gnSqgl44dWDOaMvFB6EdJby9rJIfS1OJeQv3FZ
 F77ydcFHne+ptuLY1zaH4sMA7AX+Tj/0nEImn/L+K2f4tdhh4RW/lXO9u0H/cqubp+Y8p20U8du
 CfD6cyIPDLcu6CH55GTak1vKsjNQZAkigsy9Q/a5HNOAFR85Ak9iZPSYfRWc/XbxihdjAXEiML9
 QihqozQi54DgcvDXQqs/LkVaUEiN9SsMQE+mgif/9amCdk
X-Received: by 2002:a05:7300:1486:b0:376:b957:bfb with SMTP id
 5a478bee46e88-389f63ca450mr8814405eec.17.1797261016299; 
 Mon, 14 Dec 2026 07:10:16 -0800 (PST)
X-Received: by 2002:a05:7300:1486:b0:376:b957:bfb with SMTP id
 5a478bee46e88-389f63ca450mr8814363eec.17.1797261015592; 
 Mon, 14 Dec 2026 07:10:15 -0800 (PST)
Received: from [10.227.105.111] (i-global254.qualcomm.com. [199.106.103.254])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f758f6a2sm26090868eec.9.2026.12.14.07.10.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 07:10:15 -0800 (PST)
Message-ID: <16e8c6b4-d9db-4a0e-8d18-72f7d3a4694b@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 07:10:12 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: (subset) [PATCH v4 0/9] Migrate PAS clients to
 qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
To: Bjorn Andersson <andersson@kernel.org>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Mauro Carvalho Chehab
 <mchehab@kernel.org>,
 Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>,
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
 netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
 ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
 <179717849287.1234987.9934051881040464121.b4-ty@b4>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179717849287.1234987.9934051881040464121.b4-ty@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX3hSsEGMQTh2i
 YBkWc33qNKlrsFk90LkJbK0HYAOIJsABvR6IYdHXGFlXKnam556dMUKDNMUeYzriv7+QnOTu7NM
 OQ//5JxRs1EYKe+98e0sP/AulG6O/qsVlKvZHUA6hGfpcv0FGaIpXt/zNYX3W+oHQ+kDe0Pk3Qe
 TQJfJcxOvxsNIPs+tTazlXzkO1zrSsANQoKs1VFTIRcm10fiEhIo9kn9ihP3U0pAP6K60c+GpTk
 xOcBOm1DYA+Wou2MTWtNYXTzjZOBetZNnm0VV2fFYpY+c0oGmdnJ/De8aaHeZWVSnmCY+ZEcDQ7
 6idofo9XY9c/kZilY+4lGajZaROu+lyMKV17kxY2AcDruuY0PSCYNqHIuorn4kAEhnhb2GOh8PO
 edssU5uMyhI8Sh/+sKSuSksGtYdGOtvGEAmP00lGQGHarDEhNXLlYrVjvqyjG/orWaiRK1ig92t
 F47m3dKgnyXun4V4GLg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX4pyjRJTo8MTz
 LUvbqVEptphNF/N89bppnB5VuCCc27XxBeMZXYYXnpIVYcN789W7Ht4JNQ+YJODN1z8MQVDxkeP
 GOXEwJLD8LcbBjgVupEDM62Kyj0/Mpc=
X-Proofpoint-ORIG-GUID: cajDbzvVVqKAak2CjZPf2BLebXrbUtKZ
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b2006d9 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=mKAEt_WvBhxFOPF00ysA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: cajDbzvVVqKAak2CjZPf2BLebXrbUtKZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140060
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

On 12/13/2026 8:14 AM, Bjorn Andersson wrote:
> 
> On Thu, 10 Dec 2026 00:54:42 +0530, Mukesh Ojha wrote:
>> In preparation to remove qcom_mdt_load() and qcom_pas_auth_and_reset()
>> public function, migrate every user to the new PAS context-aware API
>> qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset().
>>
>> This series migrates every remaining caller of the deprecated APIs
>> (qcom_wcnss, adreno zap shader, iris, venus, IPA, ath12k) and then
>> removes qcom_mdt_load() and qcom_pas_auth_and_reset() entirely.
>>
>> [...]
> 
> Applied, thanks!
> 
> [1/9] firmware: qcom: pas: add qcom_pas_context_init() for pre-allocated context
>       commit: ca0bc77b0b8a8d9714a42c1fb2596ab90392ee76
The cover letter says:
Requesting the Ack from subsystem owners to get this series merge
through Bjorn's tree.

Will you be taking the rest at some point, or do you expect them to go through
the individual maintainer trees? (I've acked the ath12k change).

/jeff
