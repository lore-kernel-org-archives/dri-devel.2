Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 266E0606A327
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JSud+IDu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eU8b4ejQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8CFF4112837;
	Wed, 16 Dec 2026 12:29:45 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 68C80112816
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 12:29:32 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBb2mO1449661
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 12:29:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 8jma8V3qRK3iT2B7DVS8qJlWXXkPK5iHSdfffkwaADk=; b=JSud+IDuYd+RwsR7
 m9SyGJZL6MZK+3Kz3Uw33z91+TNPti5t7FvUgSpTLOjcKLlZKKEXAE1rRHBdfGeT
 2mfHbshEaYrS+WOMQceZ4cQmDVjOMVR0FdmvWzhJvwwQ2843q9J+x0cD9Rv0RbML
 ZrNPGQe5PutShFNrfd9xAXxWKNJ4VJgYZSC2hPvvQPf0TYVPF2IdPN3Scipe57BU
 IdrmUtKjcKzpkvvSxtMLa1XXyiwI6b/Wd9HZLwmF0jl4HEA2OgaPZQp1yVIrEfEi
 wC7EzcmWxASa9v4h9hnvA7A2/hvPC5y6PNI4JQXkKS1FfSsJ6V7Norfbui0lIrsP
 Ijz68w==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse70bch-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 12:29:31 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-536540909e5so3652881cf.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 04:29:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797424171; x=1798028971;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=8jma8V3qRK3iT2B7DVS8qJlWXXkPK5iHSdfffkwaADk=;
 b=eU8b4ejQOT1jZjeeM5wQ2RwhmTeRHB+qIWZ6WfNCvtd5GdjvDtsp95scHC8ah3HzB3
 WG1zFphgHr9J/RpbXdP94LiLHIIW+4keieGcg6hlPdHyeNYf8pPDemeMq9IO3U+83Cbb
 at+Wv2OHh0KZlCDmurM80qgQ/3Dz3kdoJb7HY/R627cUfoq7/CL+/o8XOmY7QDNGhfB4
 0AKD9y0TpXIHJM38FS6MVZR+kVCdS2EuRjlEwrZdsfNWfrE14WMvtVd1CZwMYDfLyOPa
 RfHmjablZaLIAxgxLchUNszmeFpEcM8oU9tfTmjo4YoojXUShRafz4oj+utilhyQhfUX
 MRcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797424171; x=1798028971;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8jma8V3qRK3iT2B7DVS8qJlWXXkPK5iHSdfffkwaADk=;
 b=j6XSE1vE6qCCkxJZ+E8ouNJmgCVzD05Q4kfDdxoisTd1DOILGCGyz2BhqkDuC39P4W
 2pIFIRR9vEC6LyP3Ip84ZXmyxCn4SpWIRPcPWwi/U8Suk6XNOZ1UqOAha6uQ91V9r1Zc
 Moq3/peCfTUP4nIgAu3c93BLkUWADDFDN3zCDjPOHOFPhS91+Jufert3eWUnVN92+WWP
 xqiV6vGGWelYbtAhCOB10NeGI4SAR1UNgoWTpDHZ9md63b42J1dbCMacbSa83yb6/WU4
 e1ah0JjW50eYelv0YMHdxRqtrfKKrLCoHvzAUma3yURU2ev6jEFOP7HsfFghTFA4ACwE
 qpXA==
X-Forwarded-Encrypted: i=1;
 AL+hErEnviqWrXA15+CjDkNukp2jNXj0DAd3fE8kDEQKtZJEHigEqwLn8y+v1+Z7Pch/+H1Sy+fsG91sC+Y=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFWrdXXIV9ofNMJtObrv665aPJkG0png7T5SZuFMeRUZjN3hSo+
 Ja1ketKWEA54LSyD9Pz1Fgn9xKagwR8mjM5tKUgb0TI8SH5m2MzcruJXSu147NEI6Rw3AdgzOIP
 c5N/faDFnkw3bYj6gfyCTpfXjY3jZPFqh93aSeJB5wkocY3eWmdSV1+FF/hokyaothL3sds8=
X-Gm-Gg: AZFdTZcnvZmv94Ygow5OAkSE87PA63NhT0+qhiafTbL2KmraCBRuwFk+vnV1xLm6yu+
 CbGP0hzvXr92scMlzn77AY+rsZKi09yjXEWsCbnBeD4NdKDbEvusaOGN0n7ENuLo1C/XvY3eUbb
 cBih42UmwkGUSgUiN6avs6GqpQGJ8OnfbbMjw6FPO5eRYvCsBtQEpjTSKDJjYvJzeRI2XO26In1
 OK4OrsDyX4RapWo+6XvIu8E1ixXY4Uh/tQyeNFtz89qF624230duMeW6uCofnxPOhByxsCql/hF
 VGfR2gEVymMKQ/GK9z/KLFyEkxoQ/Sjh/ugXdFkfZasmCkxIWjtUJrEBl4SfKujTGdrIzcKDqVe
 3X/tgVlZhMkbhPyYuK3WLLFQLmXWmPdTZIDtezAZeOH59fq0kKxuuUItDRKxdZ8wo+D8mY1q0/h
 ODfaFxQA==
X-Received: by 2002:ac8:44d2:0:b0:560:32a4:1c46 with SMTP id
 d75a77b69052e-5604395db96mr18092451cf.2.1797424170795; 
 Wed, 16 Dec 2026 04:29:30 -0800 (PST)
X-Received: by 2002:ac8:44d2:0:b0:560:32a4:1c46 with SMTP id
 d75a77b69052e-5604395db96mr18091851cf.2.1797424170142; 
 Wed, 16 Dec 2026 04:29:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c805650fc9sm1831572a12.11.2026.12.16.04.29.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 04:29:28 -0800 (PST)
Message-ID: <e5014b36-c265-428f-8d1e-84bc328bf448@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:29:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] misc: fastrpc: derive DSP instance and physical id
 from channel label
To: Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
 Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 quic_bkumar@quicinc.com, quic_chennak@quicinc.com
References: <20261210-b4-fastrpc-mdctx-v1-fixed-v1-0-6f6e56bac731@oss.qualcomm.com>
 <20261210-b4-fastrpc-mdctx-v1-fixed-v1-1-6f6e56bac731@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-b4-fastrpc-mdctx-v1-fixed-v1-1-6f6e56bac731@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX7KwOo0Vqersd
 mfQTGMkIUjXprP2kHmQpRvmnuEft+3VvqwM/VDgQKxybo1yU1wbF/D+CdFBUH+LJneEE2Ro8CDT
 kqh+5DEV4kwfy9DnM1SkdDGtv/ewnks=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX17hPaRTM+LoO
 8lAee5s/bvLLxTPUaQYDCCY2T+P/A8rAA+LNQgCDOfoce0o+8A8TZbu7MqdBGiMKKR7icXfy9yu
 Rx4/48HG2L/6B5gLDNiKx+9GF/MKL+CrudBwbafpBcOzq0TsoNYS9KneMy+vI1CnXpIkdMJFL6r
 dVffzg/M/1rkj5p0AHB08Isb7RXX/yq298t2CT6kEriTNHMk4ESAZAeSEFXAtNW8FqexNS7wL5E
 iVt7peMUokA5xWmrvckT2Ym1jwI4bydnI05vN6vCEW9MT3PAgDOHUNzS9IYkP/qjBnaoARpmkcK
 mCfWhSZ/CGmlOfZynY2csVwyfCS8R7g66BZ40ztFXLiejHpknRBq5QOuaV32SnOeRWdERGejo6x
 E5FWKue+nO6aLomlGNve174qmvwGYdHxmJItIbyywgLSfUe5oA+ZQCde0rNQUjJRNcOyUSTBiU2
 cwz7pvTEZkCTUgkSs+A==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b22842b cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=JGOs9hpvY3zVdYPq6s8A:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: eQYUnNB3tpN7Cv4r0Zf5U5grwcCz9tva
X-Proofpoint-GUID: eQYUnNB3tpN7Cv4r0Zf5U5grwcCz9tva
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049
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

On 12/10/26 11:09 AM, Anandu Krishnan E wrote:
> The upcoming multi-domain context feature needs to identify each
> participating DSP channel to the on-DSP resource manager that tracks
> multi-core clients. Two small identifiers are enough for that: an
> instance id telling apart multiple instances of the same DSP type (for
> example two CDSP instances), and a physical id telling apart different
> DSP types from each other.

[...]


> +/* Scale factor the DSP firmware uses to combine a dsp_type and instance_id into one phys_id */
> +#define FASTRPC_UNIQUE_ID_CONST	1000

Decimal?

Also, patch 2 moves this around immediately.

The code has a bit of a "freshly baked by Claude" smell,
particularly some of the comments. Please massage it a bit

Konrad
