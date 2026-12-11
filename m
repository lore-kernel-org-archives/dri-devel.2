Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 686DA606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KDDsnlvj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kg3Nhq7A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D254010EE10;
	Fri, 11 Dec 2026 17:07:46 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DA5E10EE36
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:07:35 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBH47lb4070970
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:07:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=O8gRCpGs7+/
 erhUfOrb+xUwNUboVHk2bjTinq65Pe3k=; b=KDDsnlvjPBhjxzbJeYQhnFpcne5
 R/v9GtxHRCtH8JRH3zl4G7WkU8Gp/3an0ptc7eR1r3haqIN7ZRiPRI5uulYP5FPh
 2fvc203UQe2tctKhbB1FHv+tse/EgfDGw6Wy+iLpMQETTyvlS8s0FJKrdn91Q83Q
 +TdmhWC2teRO1ze6kJD7lJOLD7KgCfxsbpZSmtOVcstq1Yvpj1DNBY9rbjSu0RoI
 7eShRtkHJa5WmmsGor7Yo25qzNshzciM/LuR3hHUg9MJeAn9IgtreWrWcHOJzWuP
 ke/5V9A9w5NErn9qAvoRWbGeAYTcvZ58J9/A0U1RQi0lK8Z0EJCrGCBJbEw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgn8h00f9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:07:34 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b427e5a37dso1139747a91.2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797008853; x=1797613653;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O8gRCpGs7+/erhUfOrb+xUwNUboVHk2bjTinq65Pe3k=;
 b=kg3Nhq7AguzUDaIv9geELpVlSTtlsqbkkSxdY6eUX7F1yrPz7ySIk8v/dE/HyLsQOI
 90TvH4OWJXCC/2QlP/Io+IuCizSfhhJBYz1dITk+pgyPE0MPbS1PN6s6PDqsXorW9yvH
 P4/O+lq6I48TIf/kUknHyj/QptaY3wRqE42j7IY90jEXGZxYjmY4FKEmWZgxbkuMp53F
 +K4t0ebmVopMOtDuD9fTMCFbhVlvmnEyxX8KJ7vouRTQTTCQ6z9LLFzBbStn5ppTtbzr
 p1VUCXB2QPd1lQHrwj98rpMprEPlrOARbHM8z4NdV4q1B7Hgl5rcr/z8t7KEV+Omfmk6
 hcsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797008853; x=1797613653;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=O8gRCpGs7+/erhUfOrb+xUwNUboVHk2bjTinq65Pe3k=;
 b=g38GwMKbefvw6aV6xbndNolzJJa8zDHxx0FkWRbTtwUcccmQNmfBFIA3yTwNlAo78b
 y7BGyOGukgMITKpWIK9/CYWRKzoq8z1GUIV/H+fecUIB3KTU85GTXmmkxfwF4jtmQGwo
 hWBoMmJY3Nix7Cxotz/SCzoXXfNkZpByFXVSWZ19e+DUdkI8x9q7wwSknDE/z5CzfU5Y
 nQ+1RmlXuB9NHxm9gIzPU2Suw3QqxbWQsv8caYi2PP/xuyJcmItuMWbrq8OVemo9PkSj
 R4OTAn1HwBVU0pxi7FNCNPMavIahFqTXMqcQKiEq4RBGGjB09lELL1ukgiiuv4eOwDfF
 c+Pw==
X-Forwarded-Encrypted: i=1;
 AL+hErE47bRmcjoHEIxj4/9bMYLS4YJsJv+ih5vV3afAwJT0cNOytcu4WYyT2xmGFhl6pKoTNIrJdYiaAwk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEi08rTQGXenHuLZjlIHy5wK+L+Rvzyhd2i2YfNWNLjza3Lasjb
 jx+9WhrHRPvg67djITcV1dX13rpBGq2d5SyKNawNBMKqo4p/YzVduh2iE2KSX9JWf0DrzszuIHh
 O7UpTgr6PKLQNZ1kq7cNT0Y4lAe2ucYR/2H67+LE7ZZKp741UMlkFr+ZuEPIr5EzDSudmtEM=
X-Gm-Gg: AZFdTZdvOILCDk8uCbOeiNgViugN+GvQEgy/gEYlW1u247F978oMVwKTx19oOBb8Z6A
 eZvhg092T8Bgg1cVIuUvqPknR77z9kBn0m2jQr9qMza32kFwvefVtvGa1NPX5QHObSXs5AiACXw
 EZ44dBzP1El9d3f3Wj/A0M6M0FmR1biUbmb/8lRm8HcZ/mbU41lsHDbBYT88dkZT7aHFWoqxuZp
 j+6pjF3niDChcBLJcghE7Tlvl4Vb6HV9nPVKnsTFQ3AD2Kx9qC8e1/ttp7E9gR7e7qLMKvnjCe3
 iz5ygzKZxnEoqL92fr8x5u5VFXjHQOuOdCNMBi/JRs1ebp/LjMl7OM873PiHJnLdSstYTNnaOmm
 3uLmO2AbRXUi4Yu/zxxcAZeL72992wSbdIbmseq+H/uqNzF8O433UYq6QLPmDdBAZ6A3U9jV5
X-Received: by 2002:a17:90b:3852:b0:3b4:d4a3:3639 with SMTP id
 98e67ed59e1d1-3b8ba804188mr2690671a91.62.1797008853071; 
 Fri, 11 Dec 2026 09:07:33 -0800 (PST)
X-Received: by 2002:a17:90b:3852:b0:3b4:d4a3:3639 with SMTP id
 98e67ed59e1d1-3b8ba804188mr2690642a91.62.1797008852511; 
 Fri, 11 Dec 2026 09:07:32 -0800 (PST)
Received: from hu-anane-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f254cad2sm2200968b3a.39.2026.12.11.09.07.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 09:07:31 -0800 (PST)
From: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
To: Murali Krishna <muralikrishna2444b@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 quic_bkumar@quicinc.com, quic_chennak@quicinc.com,
 dmitry.baryshkov@oss.qualcomm.com
Subject: Re: [PATCH 1/2] misc: fastrpc: query the dsp capabilities during
 probe time
Date: Fri, 11 Dec 2026 22:37:26 +0530
Message-Id: <20261211170726.3263052-1-anandu.e@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201104847.46613-1-muralikrishna2444b@gmail.com>
References: <20261201104847.46613-1-muralikrishna2444b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfX3bXZoEEK7g/C
 BAmn2cLmWERLusKR2/E9cilTpymA9En/ym+/O5+3hnhDaXpZd/Cch2InquUoE3qU1VD9oYZhXKb
 j2qf2ih8ikuAGA5G/NfLzkL77vJkbCQ=
X-Authority-Analysis: v=2.4 cv=JfUpPkKV c=1 sm=1 tr=0 ts=6b1c2dd6 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=hDJjOirhyjLFdGVp-xIA:9
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfXxyfCaa87TxVJ
 J7AiUatzfTXQPC2oATpDiAN3Zj0y3S3ynS3gjxB5YpFGyOn+wPQiPSXxWEpaGn908TzDXpM27u8
 P/Rb//IwBPKOPyrrsqVI/MCKw0sLPi9U7zcDu6cIL3Og44/YN1zt3/0x9gs4Yu1EsKjARYpLHmk
 pcUyGQ+uVWYIeo2jJ0Qyi6Pa345FYcsk1jsEin06zTFX+CcKpP86VwheLm9zM52K3GXOvf1YneY
 8QJrMrV4fChf45SkzvBWb+Asq6D3Sj2KbetIP6LgmcTxPzr25ENKFU+ue8NhDgdo7n/XOYk52Ny
 eK/C5ZVy6Ft8ip2i4zBw4xcV/udg3AYsAhwU3YH8ZocS2fgmaDFVU65tVLSxYzeEzF4CA3qLNMn
 6M6PA161ZE6gJ2bKsTM+honXWLgFXB+nLWMfmenwwLvE3ufHhoe/RNpHua9gOnYCBQQPjxTOu9d
 /kmbSl/yI4U/FQjR0yQ==
X-Proofpoint-ORIG-GUID: PnCLq8y28FzkxKwTDfZ1lXAsBUf71_1O
X-Proofpoint-GUID: PnCLq8y28FzkxKwTDfZ1lXAsBUf71_1O
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 suspectscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110067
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Murali,

Thanks for the very thorough review.

On Tue, Dec 01, 2026 at 04:18:37PM +0530, Murali Krishna wrote:
> I think this abort path currently deadlocks, and that the series makes
> an existing bug much easier to reach rather than introducing one.
[...]
> Vinayak's "misc: fastrpc: make put_work scheduling lock-free" fixes
> that lock, and I think this series needs it underneath rather than
> alongside

Agreed, this is a real deadlock and not just theoretical given how
often the probe-time query is now in flight. I'll rebase v2 on top of
Vinayak's "make put_work scheduling lock-free" fix rather than trying
to work around it here.

> There is a third change in this area now, too: Shawn Guo's "misc:
> fastrpc: Keep compute-cb devices across channel removal" [...]

Noted, thanks for flagging it -- v2 will be rebased to account for
that overlap as well so we don't end up with a conflicting teardown
path.

> Second, a behaviour change I did not see mentioned. [...] Queueing
> the query only for ADSP, and leaving the other domains registering
> inline as they do today, would keep the new asynchrony confined to
> the domain that actually needs it.

That's a fair point -- only ADSP needs the queried attribute to decide
node registration today, so there's no reason to make every domain pay
the latency. I'll scope the async query to ADSP only in v2 and have
the other domains continue registering inline as before.

Worth mentioning: we have several more capability-dependent features
planned on top of this series, and that's actually part of the
motivation for moving the query to probe time in the first place --
having the attributes already queried and cached before any device
node is registered means those follow-on features can just consult
cctx->dsp_attributes instead of each one re-deriving or re-querying
capability on its own. So this isn't only about the ADSP node; it's
laying the groundwork for that broader capability-driven direction.

> Which leads to a question rather than a comment. [...] Does
> compute-capability vary by firmware image at runtime, or only by SoC?

It's intentionally queried rather than hard-coded per-SoC: there are
more capability-dependent decisions coming in follow-on work, and
going through the query path now means we centralize on "ask the DSP
what it supports" instead of growing a parallel soc_data table that
has to be kept in sync by hand for every new SoC/firmware combination.
So while compute-capability itself may happen to track the SoC today,
the intent is to make effective use of the queried capability more
broadly rather than special-case ADSP via soc_data.

> Two small things: [...] checkpatch --strict [...] kref_init() [...]

Both taken for v2 -- will fix the alignment and move kref_init() ahead
of the list_add_tail().

Thanks again for the detailed read-through and for running the
mechanical checks.

Anandu
