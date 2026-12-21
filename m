Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CABA5606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=glfdxJXl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RtD1Z273
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1639810F556;
	Mon, 21 Dec 2026 11:15:25 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1940810F556
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:15:14 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL9nkbu1657352
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:15:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 F+vaqfAPK88pWefofeKUwPyz0GmGiTgh22wlOYGbJrI=; b=glfdxJXliz7cxQ36
 dt60bcAHvej5D6huUFajs6zhaW8Nugx4n9vdy2ny8pgkEAXE7C4shtsCXeFxAmR9
 mPDzmioKTYoN3/N7Gzt9K6sbUoYrI9txP7pybg8YG/ISwmfqoZEuDYVVzIEbbuRN
 qJMwJwNx4H0slw5p2QHKarp8/UvxSfVUtJb6oY6x4wRPkI3cnPaDYRjQOiJozSDQ
 TRCIh2jzEUpqh8Fwq4EOIuxONMNTOQrVzblORJ5u5EtgGUXdBSzejYYCSeS62JHs
 RQPFIiaJhjlJOYRMTReyzqoNRiOYTFYw7F8JzhsJ9aEB5PeQlm41WqP9qnjLEB/K
 te74nA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xgege-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:15:13 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94e8dbc494bso123493785a.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 03:15:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797851712; x=1798456512;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=F+vaqfAPK88pWefofeKUwPyz0GmGiTgh22wlOYGbJrI=;
 b=RtD1Z2733USdjzw+Hfcm/RU/bUuIsC4jIgzR9yA8/P5JopL3kR1uxrgBG0ZDnFR1zM
 iNi1qoz0c9kV5oRAWEIkwoiHRGVWhLJxXj5JYWKD8MbXzmcOXjpEFuGVybpNC2G9pKQu
 mnalh5b7xhPkd52wLqe6I+E9sS1puUNO09MIcRhTqh/JW6vGX22kk5APIxu680T2j5tB
 1MajpRgYA8+s6DfHhp4JJXMFBDvJ7IWHRKSZQS0XJ8D6jruXUyuSD3xvWo9dmsgOE4DZ
 3GXkl2p3nHRMeOqCOH5I0iSmwM9mHEwijynu+K0RtdUNUpulz0br5xD0AvcjoomRRsZi
 Geeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797851712; x=1798456512;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F+vaqfAPK88pWefofeKUwPyz0GmGiTgh22wlOYGbJrI=;
 b=Goue/JK2KWNLsxWee7JLeCbLqOdYTPNBCYpT035Z5cCBM2L2DSsxl+FVMbHpdP+SVR
 b8/2j3PPZwVUzmR6+6uo3KbHruE1PGwNmBBI2yOIC0MAKQn5/tLfuVkqtTnD3wRCXne5
 MbBu+ubpKlRzWUzpuLCG74Hk4VFCgMpFfbHR+t+th9XSxirqx0K5CaU02pnleOFtnXcW
 1BXW6sBy0ZIQ1TUm2SvH+WiS+RFC1nYGj7loBnQS4K4GetwlCR1kWPtpMi1OLxwZ8NzY
 Nk4bHBhHtYlZwLIxwWFHPqLPYFAke2BroGCeVrSYAXiO/LsXOa3bzsg7O7Tc5+EMBjqm
 i4Og==
X-Forwarded-Encrypted: i=1;
 AL+hErE6E0m4+vpmdLrhQm15bOCzJWo/bF7ajftTBQLY6ENIAfsVmPKR1XpbvAiA8ROR1bmBEn/UKqyV/Js=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEuXZsX6iSkrAiwI9H1067EKAnLTzU74C9HetyJ3ndv00442GCq
 D2Pha1q9fFZFCE2/znrQNzzhPCRROTNx727pmJPhD07mKmKqSl/cx8FDpinNYSEj0CVoRHps+V3
 n9aJQYAaITK8F/mRzIGAWPvXknJlP3bjDF8x5DBhIGzht07lWDxuxRKdH7YcsB82uxRzooBU=
X-Gm-Gg: AZFdTZf2VAcGrFUa/Fa33fo1PV31penjPS2/bdu/C87nKJQBBOo/ozbfucB3ELH6hDk
 94yZeFDjjamhNkCLNUvTsKVB802uT2JFye80sG6Uq4XdeA8SQ6JQBxLlTxPg8rj5rOPPfHqEcUt
 07xuCSdUDEoTiq92In8gjltVuDiArKv0fjcHbObfx/r/9MB04DH3goz+IreGYm9VfmvZVO/CHeR
 kgudbFprnnXuOWHccESH7wrAmOXqx/Q5NR6L5FpF/SUnVvO6SwjN1p8KJWmXf+Rp07gPfVQtY8+
 AXhem67R5O9+12BusRpeUNAYgmNeyUUdXFUyGsdGpyR2CqFNWSoaCQZIKR42/GCeU0mBEUus/bi
 pVg7SwkDHVlPGJnr3ohT7evhGeAxEOZ4/O4hQvp2vDpPYJ5rAnLNRkC+FlfODrbOx3vjme8mSNf
 elp/nDdg==
X-Received: by 2002:ac8:118c:0:b0:55f:df53:2577 with SMTP id
 d75a77b69052e-5606a6e12afmr122904361cf.5.1797851712330; 
 Mon, 21 Dec 2026 03:15:12 -0800 (PST)
X-Received: by 2002:ac8:118c:0:b0:55f:df53:2577 with SMTP id
 d75a77b69052e-5606a6e12afmr122903711cf.5.1797851711642; 
 Mon, 21 Dec 2026 03:15:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ce43f608b1sm1893642a12.13.2026.12.21.03.15.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 03:15:10 -0800 (PST)
Message-ID: <b5549bd0-c894-4450-9b70-c923865e3ac0@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:15:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 8/9] drm/msm/a6xx: clear the GMU TCM retention on
 destroy
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>, robin.clark@oss.qualcomm.com,
 lumag@kernel.org, abhinav.kumar@linux.dev, jesszhan0024@gmail.com,
 sean@poorly.run, marijn.suijten@somainline.org, airlied@gmail.com,
 simona@ffwll.ch, konradybcio@kernel.org, akhilpo@oss.qualcomm.com,
 jordan@cosmicpenguin.net, antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com,
 stable@vger.kernel.org
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
 <20261221-dpu_unbind_rebind_display-v3-8-edc3853202f8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-8-edc3853202f8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b290a41 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=6cH_ks_9R6XxXeiha4QA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: OXJL8XR19bIO2YMLhAg7L0o9UW9PENLw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX+pD7V5yUqYvJ
 doj4wJMUN5H19eanhqwe44F6zcQcJ7Ozn+T88+BDrrCn7lm7mtCStgNXkz+f3dzY3cOttSqCXg0
 R+OxJ+/qnW0OR7IHV4SqK47dWxnvzBLxzsZbELrJUHXBMmSPQWoKMA0FcY4Xc5e84EKpMjvojV0
 ApibiUndkaur322RFxGozIwooXoy2/4Z+Zimgezy8c5np5SDDwErYx6xCHXmUZ2JlOa5AbD8lh0
 YusbFfbvWPn/PoTcMC6x1buB+Mlxo1xAemzujvPX3DjKbGObcVX4opbBc0dSDT79MCb2GxUmMuF
 iXocAOVLI1VYIfQUs4XO4qNwbocNSuK5xy4aBBSN88XHiAgT14XSnQxd2ED9GIgUlBa9qXdRjFu
 sAV40fgls9OpAsuJGGlGo6mcaYjkYV5snRCynVtG8DloLp4Ufh0qnToPFt03wjiR+NdknzlW1kf
 USmVffHOhZeD4fNoxDg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfXwdXsXy9RqdMB
 Wsv+JNwJH2k8mcIS3rJKiPU1cUj156dlgJGnfygsAERYh6v62CJco9f10xwHigF40LfUtUoG+Rx
 Du/M6HNu1/M/R3MIhI6d/HDL8xRJb9Y=
X-Proofpoint-GUID: OXJL8XR19bIO2YMLhAg7L0o9UW9PENLw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210029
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

On 12/21/26 10:11 AM, Yuanjie Yang wrote:
> a6xx_gmu_resume() warm boots the GMU when the TCM retention flag
> (CX_MISC_TCM_RET_CNTL on a7xx/a8xx, GMU_GENERAL_7 on legacy a6xx) reads
> back 1. The flag survives a GPU unbind/bind as long as CX stays powered,
> but a warm boot skips a6xx_gmu_fw_load() while the icache/dcache/dummy
> buffers of the new instance are empty, so the first GPU open after a
> rebind fails:
> 
>   *ERROR* GMU firmware initialization timed out
>   *ERROR* Couldn't power up the GPU: -110
> 
> Clear the flag when the GMU is destroyed, so that the next instance
> starts with a cold boot like after power-on. Skip the GMU wrapper and
> RGMU, which have no GMU firmware and never use the flag.
> 
> Fixes: 4b565ca5a2cb ("drm/msm: Add A6XX device support")
> Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---

Sashiko is concerned about races on every patch touching GPU..
Please check if they're real

Konrad
