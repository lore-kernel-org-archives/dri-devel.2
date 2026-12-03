Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B74606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 02:08:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n0FZbDO9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AeIo6Z9W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21375112737;
	Thu,  3 Dec 2026 02:08:06 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F30910EB18
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 02:07:54 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B306JFi1791536
 for <dri-devel@lists.freedesktop.org>; Thu, 3 Dec 2026 02:07:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 EWBIAVzV/2KPnzj7qPNlisHwYif3sz/VcOkCzYsR088=; b=n0FZbDO9FP2xoi6T
 04hTlzC+6Jc3w+zfXEqWxKT9ZXmSmm2nSw343ij9+uKg6HfgCbQzq625Zr2e+G+q
 b/3NeXv/M2IR96/DG1j0CEJoj4qe+OFksOk/uZrTluejTc0TY8T9f4Cw55EQJneP
 UqvK8IbfWfOFsjMnbLYxChaJysRwstgqt6HHsBaimZJyLhGPb5AXNGpAA1+kraJ7
 xq+PQYBaNtBBCqKJYcNuWuMPiZ0MhU71KHa2rOQYtdiNkV0oKAoMBLArLLKPZRMh
 ItAcv/ykW6eep0iOFAIfCRso3n/drf9RH6C/2SbrdTwZ3NcCnRxq4pPjI+erszH8
 pOMNbQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamypamx6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:07:53 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b59530b9beso3219603a91.3
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 18:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796263672; x=1796868472;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=EWBIAVzV/2KPnzj7qPNlisHwYif3sz/VcOkCzYsR088=;
 b=AeIo6Z9W6bFHEcba2qB5AuX13/IiyDhWfvLmH/HW+/Z+J3Lu6OAPVkNoiXOlXRKBfO
 o85OqteUUP3AHQcwLwJ9o7v+ROE1eIcwXcXNQrCKqFBDEFWgmzkA3LvzfDMnOVbapIJj
 phYCFfiDRItlsIS2UyV5a9Yv0Dt/e3DJ6s0EgX56p6tT0X3OBX1PQ569HRP2SxS+JPhp
 mLRE0rk5pDf0c98wgUvJCKxYGZUsfXWpL416FR5nmKQfaqLhAymc3LIFKkeHQvEJ9GNy
 LGBPQTJ3R3/PWMsvwLn3hQRA/REQuIsbEmDvFjO54Ip0tAaTv9FtTDWrKyCkdUmlSHls
 c+sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796263672; x=1796868472;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EWBIAVzV/2KPnzj7qPNlisHwYif3sz/VcOkCzYsR088=;
 b=UGtEBczG29AndPwZPYpc87QsBswhE8f0R9sPIL2P6psRox4K52bz3y+VLmZvPJu5Gn
 4bmRyFtxgh8L0w2SW4gSBnqhZOKxZjnMm6UZ/0DCF0x3+GC4U+0u0RilzRGHycGKAngu
 GZToWVXdlNiFyv6ZL0/n+Hn2KHaRcgc2rf6Kz0kPtIf2XrzSN2PkxuII28hbPYM+Abcj
 Qd/aqBNc74XL+mn/R1Zllg2X58W3TN2oJv22GiBJ/EohFagh/gujIanCqY/FudFcWqfH
 AwRPkwTBno5H+TUWrI+RLDKs7pXi8Fg3zPrl8E0eMC3lhYYBzFtUhPMtLA6YuzKOy0sY
 LL0A==
X-Forwarded-Encrypted: i=1;
 AL+hErHrfzaEo3/DLNJI5ERQq0wB+wGux1Z4+YSqMa6UTavGXyP9Q54ps4Jya8ATtMJ+JL5ePC8OOXHtDYA=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8+r5N9Ln+sOKgnnes/hjHHZdbmF8kNqGsyFg5usAUb5XPGqMNM
 HXkdVVEsR3eCmx5RbLIvgF/76XgfVzPtoXXv96tV5czZ6TpaCJ5nmuhYmUOJshFkVuBtotPQ0IG
 osW/msi4n2ifeTwzbV6V9csgCB0YTiz+seEta7h+yD2XWekBAwRIUsE2FvlL+mE6rwlulwJ0=
X-Gm-Gg: AZFdTZcoPBNuV8efHrf7N/xDzKU6SXfqVbr4LH1aHDmTLYcW6swqgyLTzUDWrEGFyU3
 aW6L5YsOYCCCkdysIRvJyvWyoRZ2mrWKyjqcVcgbrUD2OcDN4cYgQ5BPJxYA3NZ0Cui+icxAK/b
 unHsGeDjovGRcNausJXXJccnffDxICzK0XLb6ZpdWZhBGfGVURzLDdMp8Vkf/RjnxVbj97K9FAa
 oRJVnAavnJEEKgySJVP+jOEycjE6bX2TSzrL40OPV6lEhHbM+5DRei8mK0qScCkkV3hCJ2lK7Pw
 5G/FSByJRsA/8nZA2J4HMYGhmJWDKL+Y217jJgNEOvTTHSJ0OIplrsU/TNSx9MnTE48g+TgN+4+
 b4tVfEfmEiajEoaRo865upun8BDg2LZu9Awdc7QNCKtZNfUlfFYldLksLZt8XiMu7GHFIWVfCOj
 0q
X-Received: by 2002:a17:90b:3d4d:b0:3b1:7329:a121 with SMTP id
 98e67ed59e1d1-3b41c8d49abmr44324404a91.12.1796263672261; 
 Wed, 02 Dec 2026 18:07:52 -0800 (PST)
X-Received: by 2002:a17:90b:3d4d:b0:3b1:7329:a121 with SMTP id
 98e67ed59e1d1-3b41c8d49abmr44324362a91.12.1796263671534; 
 Wed, 02 Dec 2026 18:07:51 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d10d11sm1702642a91.6.2026.12.02.18.07.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 18:07:41 -0800 (PST)
Message-ID: <01fb2c07-331b-4124-a600-530d942a535b@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 07:37:37 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] misc: fastrpc: map ADSP remote heap into remoteproc
 IOMMU domain
To: Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
 Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, quic_bkumar@quicinc.com,
 quic_chennak@quicinc.com, amahesh@qti.qualcomm.com,
 Tyler Baker <tyler.baker@oss.qualcomm.com>
References: <20261201-fastrpc-kvm-iommu-v4-b4-v4-1-b83c79d2c541@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261201-fastrpc-kvm-iommu-v4-b4-v4-1-b83c79d2c541@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAwOCBTYWx0ZWRfX6zGR6E68NDqr
 yrnOytg+mcztnQ+sTDd5huRwZKQSFn3qMLN1VWVwRrbmHy5pAad/6QqJQ15BDRG8AoCdaeNMLdm
 F0T4hJeMtrbpgI+BRqPa1liy9NWBlhQ=
X-Proofpoint-GUID: UML-vmMqKioy5VGD8tk13ef-C9PEFeGj
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b10cef9 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=Ks1o0rA-DlUU8ldYIXYA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: UML-vmMqKioy5VGD8tk13ef-C9PEFeGj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAwOCBTYWx0ZWRfX/sCcfK5uwdoc
 8Iq3Jh4k5vh43docOFcUKlmDkUg3X6jGMTNha8rEDAX42ry7SrUx69i7m4Sk3zySc88JgbjIQU/
 mu1n+fdcn0tprNFJ/kUmBINfWIqGFVdn7Di3zKvCW1LnSMRmKJmbeTTSprN+qY+6dCRDFZvyT4e
 KHW/Dg2xvtTkAAV9azezB2CTjxIMTvf54LUS8EeGz3xokdNYPR6i6kCY3hwLMrKq/wVqvRVhi+x
 RepXZUilZ/dWXhkdPwMjA5GAR4AhBSQmuAvLiwWGitS1lpxPLHjfXnbtQRYPbO1KcHx9dFmsU+C
 By8jAU8tfYzgwoyY2cT7fFxMnkkJBYEGrCilaTC14/8YcR1AlWq4M4dgS1WvvTwbP+p85N0NwIb
 utqGIzVo2gGf0SYGLN+LmAY7tHuxsNNKJQBPnWM9bsZHgPt6ML6QFVmJXR6RGSynSwVkIz6Gyw4
 BxngDR6hHMDt3Gzgadg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_07,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030008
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01-12-2026 19:40, Anandu Krishnan E wrote:
> On Qualcomm platforms without Gunyah/QHEE, the kernel runs at EL2
> without a separate hypervisor to manage inter-VM memory access
> control.  In this configuration the remoteproc is assigned its own
> IOMMU domain, and any memory carveout the DSP must access requires
> an explicit mapping into that domain before the DSP can reach it.
> 
> The existing code calls qcom_scm_assign_mem() to transfer ownership
> of the ADSP remote heap carveout from HLOS to the DSP VM.  This SCM
> call is only meaningful when a separate hypervisor (e.g. Gunyah) is
> present to enforce inter-VM memory access control.  On platforms
> without such a hypervisor, the carveout must instead be mapped into
> the remoteproc's IOMMU domain via an identity mapping (IOVA == PA)
> using iommu_map().  Without this mapping the DSP triggers an SMMU
> translation fault when accessing the remote heap during audio PD
> static process creation.
> 
> Detect whether the remoteproc has an IOMMU by checking for the
> "iommus" property on the remoteproc DT node and store the result in
> a new use_iommu_map flag in fastrpc_channel_ctx.  When the flag is
> set, map the carveout into the remoteproc's IOMMU domain instead of
> calling qcom_scm_assign_mem().  Introduce fastrpc_remote_heap_map()
> and fastrpc_remote_heap_unmap() helpers to encapsulate the IOMMU
> domain lookup and map/unmap operations, and a shared
> fastrpc_remote_heap_release() helper that tears the mapping (or SCM
> assignment) back down, used both from fastrpc_rpmsg_remove() and
> from fastrpc_rpmsg_probe()'s error path.
> 
> Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Eliza EVK, EL2
> Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>


