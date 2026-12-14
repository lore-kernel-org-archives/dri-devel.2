Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D4C4606A69A
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:11:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kKuA9IBJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JOZhZe8X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9CC6410F49B;
	Mon, 14 Dec 2026 11:11:22 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F97C10F4C5
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 11:11:11 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEB3j2Q1047428
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 11:11:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 STIR/zWd+muv2HZzgR1nOfne+GOHWrjfy3Hyphynoao=; b=kKuA9IBJXl0AR53g
 uRg73SHjOJGV0jeGmXri/64sAxvZmw+Y4mp3wKcq/WG8eD2+CWQXkmPdkk8rWlsY
 JJpvX6peYcrn+ULFF6incLCyF36bVdFn/MA6GecptpyFYnC3kMZe/Sstv/pxykQX
 yb/qiIcZC2LZt6Xso50XGyqJvJJRcDJys2dXn1HQiF7odqkh9rhhhmkG0BHObU0m
 z94ciWh6hhAz2p0MG2aCgEOiMeRTYuQE0epm0+ZbjyMFOp+pUTTTNThQskk+kDz9
 4bcG8x5R2GevJqc6cBmSW+AcyfDKFBLHQvUvko+AtF8R91sWffZGxOKo3xvmqXsA
 E74B8g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gr0x7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 11:11:10 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94a7401e7a7so95531485a.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 03:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797246670; x=1797851470;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=STIR/zWd+muv2HZzgR1nOfne+GOHWrjfy3Hyphynoao=;
 b=JOZhZe8XOd4HdlAqA/IXYY14qldzQ1alkM3DeYJ8snqUEiVKUJuhC0XsLZuXTbS1sa
 6EtN2tKuQudYZTC+J8RkoTzuOlKwnwPRSTK6wjSa1X7VJV9E/cIXQB6OCOpIgzS09MAf
 pAfmyQd7OM5b7oTMJagO+HSziv7eLoK1VCePdIPAsuTbR4hBp9u8cCDkXt1nK27IxMMm
 iYhUEWgtyhNZ7RvdtcFhNzN2tcJRoxBBs4Khdogptlpy/d2PufR2o65OZgD0DqDrERDo
 WgFhip2WjdRfQT+lx6CvaSn1GOMXIArQPkEiDSkXPXPtu14XKdJxYoinmpNER1RxKJz4
 EZ8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797246670; x=1797851470;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=STIR/zWd+muv2HZzgR1nOfne+GOHWrjfy3Hyphynoao=;
 b=Y/yugChYm8I3Z97FoNmcPYJLi7sVsqtp3f22wW9OIFJNyCwZ9kgMGPA9E3hR13WxpX
 Df8KcLxtnDfyWacB2pkw17ZhqWnSfr9Nq9AQBmsk7p/Ms6/zq3TMPEISXNmVlr4kJWA5
 GHWxqhL1gWPwAYX/e/b0ovivaYJWAIbnpCUUmVLGzJMqOOfBv4tzTc0g/EIJW9nDHhLo
 +NyPRzeU/lQYRvMPeZpRplEc9/+fpcaZfXiGfdEc6l55suhiylQcqzicjoXK+sq0ATLt
 P1/MWc6rv9CfllWuoc3awfePGvtlrk9twqhV6AJwVmDGzRX3+NWcKbwI1DG+jUlPHXP7
 NG2A==
X-Forwarded-Encrypted: i=1;
 AL+hErHGJAiHOCVIXb+PFUD/s3tShQYWRSAooj4D4MEM7xh8wdd9CDfOGotS71l7hNDXEZRzyGrPbfIpMy8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9VwqkrMjDILJDVh/91HmBhYa+oHxpa2cJv8z6O3z9F4ZOuB5BQ
 ZnEhKFkVNB/lUk9bsvw4oTCAp9T4XPO40uUyT5qezRs8QDyeBNABwSgJ/KetUy2x5DtVk69IN/d
 o6B9DD2xsjU4ot05Wuln2SP46/HBfsG68RZdQuCmJy+frdBsmdjGKipc1zIMnK39fv3d/Vf8=
X-Gm-Gg: AZFdTZfmelQpq6fyEqbX3x2xnCquujVp4zYHKc+fQAxfOTal/ZK00HG1mei+deaNr6K
 ao8pcGRq8ky8PJi/dPw8rdb+i71zNEyNqnrBrcWx0BDgZuH56Bo7Ud+aV6wbjQ3DEM9j/bClkmT
 hkxTq1UNnPrLjuK/Sawm4X7MFvZQXP/WkDXJBfwwTotDHMPa+4QrMwLwJEUAYa85LVrwuvDaqoi
 aXMMJXi5TmcK4Mh3SZl+McDbuWAFD5YmBN3NwGOKJJaY0DTKleUmngE4fQOcKr7o7bqhKkDRmnJ
 bOgCCygC7EDng+nQPukLhj2bsbQD5z2OMLsQjEiFByrrs6bethRWI1SxlYC6MlBumY/l4ZHQgI4
 Nub73IiwydHCpMH8XNyUgZkeUj+dbEQDi/M8p0FZ4MrHIBU0qXAT4UQMM/pGIK4xgrvWUBRc=
X-Received: by 2002:a05:620a:a8d5:20b0:94c:9538:2f0d with SMTP id
 af79cd13be357-94c9538310cmr471677885a.4.1797246669517; 
 Mon, 14 Dec 2026 03:11:09 -0800 (PST)
X-Received: by 2002:a05:620a:a8d5:20b0:94c:9538:2f0d with SMTP id
 af79cd13be357-94c9538310cmr471673385a.4.1797246668860; 
 Mon, 14 Dec 2026 03:11:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c40db0fdfcsm1892191a12.23.2026.12.14.03.11.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 03:11:07 -0800 (PST)
Message-ID: <9ee536b1-cd8a-442e-a05c-ae6f1ac9478c@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:11:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] misc: fastrpc: allocate the session at attach and
 create, not at open
To: Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Bharath Kumar <quic_bkumar@quicinc.com>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 linux-kernel@vger.kernel.org, quic_chennak@quicinc.com,
 dri-devel@lists.freedesktop.org, Arnd Bergmann <arnd@arndb.de>
References: <20261214-sid-pooling-development-v1-0-e2d93fe7640f@oss.qualcomm.com>
 <20261214-sid-pooling-development-v1-1-e2d93fe7640f@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-sid-pooling-development-v1-1-e2d93fe7640f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX0rp2t6EtSVD1
 2ofMynNk+FqI3sxYjhh4VaWq2DYxv+xC5TPzmaKMTneBqlAusmVNgU1fRXnufK1wRTtHwHXpFlY
 +9jxYfbbEnZSWVf0xAw4vr2hPAbQSj0dG8QIfpDoMsoknQRqhj0RQxpCtO4WERmiTJ7B0HZbvB9
 rdm6+PjpLFAlPIy923CgWeBc/ju32O/k4nkfvpwiIWx+o0J+52fJmMjeDg7kiXftJ+4vReQCcto
 T0UE2H5fyslt0qApgBmjXBSV2G/IgUrL0UgQtGzfdrzhHNf3KELinLE2STrvYxCAMyaR1yx1RXI
 7qGtCOre17i39IBAtdQScvoafVvZgULOqTab0WM4G3IyxCyK+evhR0eUFovK17yOIA13akfeBR4
 WBVaT6lQoRuHM3NStNv3WLyDnWFdsGT28YGcu3AFpm+SZvYOmTXszKfokoUcTy2v7dF8Rtff5RD
 VgL+4owioTClRvHrCeQ==
X-Proofpoint-GUID: gHVNOABKRxinN9sT4o6lMDZJPgnHdIta
X-Proofpoint-ORIG-GUID: gHVNOABKRxinN9sT4o6lMDZJPgnHdIta
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fcece cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=dAeWBbdRlMpz4ACmskMA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX0omRumOjFpVm
 CUE6NjKjdEg6STgwnXKFOwqq5IMNwuvnNqBzD7PUXSsqdg1b1q32JVP6QpsNj5QfxYB/ewe8bsU
 BYS476VKon+ql20MW74wu9dt0iTQhco=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140043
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

On 12/14/26 7:09 AM, Abhinav Parihar wrote:
> Today open() takes a whole SMMU context bank (CB) for the file, before
> the driver knows what the process is going to do with it. A process that
> only opens the node, or that never offloads, still takes a CB, and open()
> fails with -EBUSY when they are all in use.
> 
> Allocate the session when the file attaches or creates a PD instead, with
> INIT_ATTACH, INIT_ATTACH_SNS, INIT_CREATE_STATIC and INIT_CREATE. The
> first free CB is taken then, as open() took it before, only later. This
> prepares for a session that depends on the type of the PD, which is known
> only at that point.
> 
> Attach and create allocate once and never move a file's session. A file
> that already has a session but no client_id, because it allocated
> through the device fd, keeps that session and gets its client_id. A file
> that already has a client_id keeps it and its session, and the call
> carries on: this is what a retry after an interrupted (-ERESTARTSYS) or
> timed-out (-ETIMEDOUT) attach or create needs, because the DSP may still
> be creating the PD, and release then sends the DSP release call for
> that client_id. Any other failure releases the client_id it acquired,
> and the session unless the file already had it.
> 
> Attach and create decide the session and the client_id of a file, so two
> of them on one file, from two threads, must not overlap: the four INIT
> ioctls take fl->mutex, which the driver never locked before, for the
> whole call.
> 
> One call can need a session before attach or create. An allocation
> through the device fd, which the library does when no DMA heap is
> available, takes the first free CB for the file, which it keeps for
> attach or create. Any other call on a file with no session fails with
> -EINVAL. The capability query, when the cache is cold, goes through the
> file's session if it has one; otherwise it goes through the first free CB
> on a user of its own, so the file that asked is not bound to any CB.
> 
> The client_id that identifies a file's PD to the DSP is no longer the
> session index plus one, which would not be unique once a CB can be
> shared. It is taken from an IDA, starting at 1 because 0 is what kernel
> invokes send, when the file attaches or creates, and freed at release.
> A file that never attached or created has no client_id, and no release
> call is sent to the DSP for it.
> 
> Depends on: misc: fastrpc: query the dsp capabilities during probe time.

This doesn't belong in the commit message. In fact, the commit message
needs to be rewritten since it's an unparsable wall of text with some
clear LLM smell..

Konrad
