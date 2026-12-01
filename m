Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B0A606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 01:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c2zLnfpr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XMxHVeBi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AFFBF10E354;
	Tue,  1 Dec 2026 01:43:33 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A908910E354
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 01:43:21 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B10WX4c3341037
 for <dri-devel@lists.freedesktop.org>; Tue, 1 Dec 2026 01:43:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=HSZv9pkRnCGcqBWkjWr0FlNF
 4KxfJZ4fTuhpxJXXBuA=; b=c2zLnfprq1vM/TTJjsIkuiW5boWPSKibmrhKcm+N
 CyL3wWEHFNJggiC/Qeqice7WKmk1aFm3nneHlrFSRNlnRkcF8J8HDeW/8+aBiq/E
 T2rLpEzsxc3Ok1AAuJQ6HjyxEwHnOVSwBwmg8PzaZjM8g2Pajc/HYsrgJZtbafK4
 LBBjAFU95+dprytWiCX4BZAnlkxCB8drE8gid/NL1Mbhc5VNC02iL5l4SdYsS5U9
 IH6RQHsYn8G2vh1h6pLmFPvnJ/xeyfxmncLTzNG7tu6TceRMUJubnqCi75Uk6dau
 w/czBLCUiI83AL7DHYUMmLZI4ccbZT6En7MXHKRuqYiH4A==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dugc4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 01:43:21 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-3869accaac2so7171937eec.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 17:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796089400; x=1796694200;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HSZv9pkRnCGcqBWkjWr0FlNF4KxfJZ4fTuhpxJXXBuA=;
 b=XMxHVeBiKOdn5aW3x8XkfjQwYNEqMG3qItWt7Q0kuhgu6Xnb+15Tqq1NSnsKGJbVxU
 vEm3gEFovQcaCsp1WVCZFcfPAL7BMwxI9N8f2BGRi/p30uUJLGSSXxT1T8poZUf5wa99
 BV0/1NCoCjCtFAjW/OMivWFC36BBL38fxU/UA+2kq/IbvkEmBw8ILea1T6cgqGYdOKcO
 hunGRckq1/wzioN7lh59AW2jCOJhN216qxVIUUZUsM+vlFwVg+ue96oKgB8LToMjJ94X
 7ExyTeMzz6bMhSICjDYJQJ75OW0Q5vxLMajGiMm1/yZ301ymvoO77qLVPXGGUwAE//H6
 85SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796089400; x=1796694200;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HSZv9pkRnCGcqBWkjWr0FlNF4KxfJZ4fTuhpxJXXBuA=;
 b=DLgMUyDPaiuVWip6q4BhkihFk39OvncJULAiA+dhaoNtKZhSeBXe1j47fTDUfjcp6Q
 YIjPa8Ca9V5PZJzH1AIwQ4SoPduEwfDwneFpSEu2/bWE9BgIX9+A9sZ8rMEH4chhpo2d
 0/NVpXqjHXgyY25TuB0u2AJelMy8uPnOH/G/FY1nhWINJ8X+QsWVfUP+O8wPlEFwoF6q
 me8hDuPrWftvcWSfmK1jqtElzvoweE63LkCyvkFPamlteqEpgcAOHjJG1eVI34oHLt0j
 nKV0VnQ0ks102PDlOwZME9dBKqpUcTBAyJa1cotwgKUGJoK/7VBpZWNLtcuk9O2PmVt/
 Xn6g==
X-Forwarded-Encrypted: i=1;
 AL+hErEp115jUFycnqql9aaOGEfZ5cE0tke1C2o1Srk+rQmj1KxEdO5sF4B/q6srwTTCGafCG2up1cjZNRc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z86QY2jVdujsC32Hhs5oSypKeoTZeIfZ3EU7yFWJihO8UPaZ+zI
 Vkb6M+UiODYEnwhvKylXU1IwYY2EggnBm9gcKtrLKhOlLj7THK4IUjJYca1ordcTlMPS8uk0upl
 HndJ6X1dEGKBsR7LTdTJoMhpDsKGMwEM87frEsxXAdLZpu4O21hesrC/xhakNm5G9JfOic9A=
X-Gm-Gg: AZFdTZcQCjklB40OY587BSnOTsl7pbukmhxHKTN5zboUt7mNEud0X+/GJJxBSeB9OT1
 FP/Ca92AIbtELNmO4ESbM3RlMdgwCaBWHARZeNGaZxSxJUAjxIrbOZ0tk3VAxObeiBcgCkIidqn
 JQjNm4ONScYo8iD3E0Fg+f87xRoNEJ1yj/6mG/O1JMqTNkBvjrE5RntQLiSlLEJIg5OsLKAHVpl
 rLrUHv7mc21I4HCMIx69VnyEzzet1Ygam1HpRYo+zPWNJy7TDUUpNJl+v3qsMQf6f+9sQCCXws7
 rL9gwjCmblcLDgAh4fHIUs799vVYbTrgvYzulan2HQ2vBCUL2KIs5XfCm5SdWXkJFQ5h8oC0UDY
 NZ7Pn1KQ9MIijLwjACpwmCQWRkd1S/iL2ZSFqyHcxofYLgIa48j0hQN6YpcjnYAfDJH9HoJl9vF
 wsohN+5lhkKZNM4g==
X-Received: by 2002:a05:693c:8084:b0:386:c5d3:72fe with SMTP id
 5a478bee46e88-386c5d37550mr20440699eec.0.1796089400351; 
 Mon, 30 Nov 2026 17:43:20 -0800 (PST)
X-Received: by 2002:a05:693c:8084:b0:386:c5d3:72fe with SMTP id
 5a478bee46e88-386c5d37550mr20440669eec.0.1796089399782; 
 Mon, 30 Nov 2026 17:43:19 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386ffc4ab65sm18851666eec.22.2026.11.30.17.43.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 17:43:19 -0800 (PST)
Date: Tue, 1 Dec 2026 09:43:14 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] misc: fastrpc: fix self-deadlock in fastrpc_notify_users()
Message-ID: <aw4mMpG-BuFtewv0@QCOM-aGQu4IUr3Y>
References: <20261130035246.4119744-1-shengchao.guo@oss.qualcomm.com>
 <bc85a7b5-887b-43e6-b929-ea7ffafb153c@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <bc85a7b5-887b-43e6-b929-ea7ffafb153c@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: --Ex83O2oRyRHq-3-cnbRQqTs6q5cxwE
X-Proofpoint-GUID: --Ex83O2oRyRHq-3-cnbRQqTs6q5cxwE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwNiBTYWx0ZWRfX9CGx8q4KKl/0
 uNimvHhW34oLF8MNRJfwekoI9iJEEoB9u8XltN5K6q1LK2V3w7JH0TkoBgxA8xImB//LwmOakRl
 vUYXYmfwo/U+JnfhEQoRnBjmbv9lVVlamQ4ez57KueQTNSrMXFAgOf9jNh4ZZamwlURjg3MUKd6
 5eThY8TgjrzLHqJ+pAAD3SONBwbW0CONK/dXUumpRkOQ8xKSAyDkZ4ERszrA0TnTR2yp0S+ZQUD
 hya3T7gl6876W2EW9Z4MzJy7QA39cFwTWEj5Hw2JnwzWfHacQ1akPPCvL6UQyzjcFjmoxpKBHdh
 pyrM+wThmm04dZ6wciWfimfGizjpdZC1w/Xsi+roZDiucKs+uQu81hOBUSkuh8qqkNgN0fIqgeV
 XbYb+S3LlDwkMBDpQxSYH6CwSmXyA+ddwwRauHI6turShWmsufJJUDVjHC+4F86T55VOvbqF2Ra
 MEd08fYwE/1+oJ2lDIw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwNiBTYWx0ZWRfX3BvWs2uI8k4M
 WCMSdWwT50jRAs/umUTcDfqGDozqTkelKu2ow+ComdRPZfhw54ek4fWAyqsoV8WJeyHSowoZpSU
 rDac81ng89BHlZ3J+co4kIu6RiXOQEg=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0e2639 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=g--68duIi62PeIg6pEMA:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010006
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 01:40:35PM +0530, Ekansh Gupta wrote:
> On 30-11-2026 09:22, Shawn Guo wrote:
> > fastrpc_notify_users() holds user->lock while it walks the pending and
> > interrupted lists, and calls fastrpc_context_schedule_put_work() for
> > each context. That helper takes ctx->fl->lock, which is the same lock,
> > so the CPU spins on a lock it already holds. Since the caller,
> > fastrpc_rpmsg_remove(), also holds cctx->lock with interrupts disabled,
> > the CPU is stuck with IRQs off. Any invoker woken by the preceding
> > complete() then spins on fl->lock as well.
> > 
> > This is hit on every remoteproc stop of a DSP with an active fastrpc
> > user, e.g. on Nord Ride:
> > 
> >   echo stop > /sys/class/remoteproc/remoteproc1/state
> >   rcu: INFO: rcu_preempt detected stalls on CPUs/tasks:
> >   ...
> >   Call trace:
> >    queued_spin_lock_slowpath+0x248/0x340 (P)
> >    fastrpc_internal_invoke+0xa8c/0x13e0 [fastrpc]
> >    fastrpc_device_ioctl+0x6e8/0x10c0 [fastrpc]
> > 
> > Add __fastrpc_context_schedule_put_work() for callers that already
> > hold fl->lock, and use it in fastrpc_notify_users().
> > 
> > Fixes: 3f645f6884b5 ("misc: fastrpc: fix context leak and hang on signal-interrupted invoke")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> 
> I believe this[1] addresses the same issue, can you have a look at this?

Thanks for the pointer, Ekansh!

Indeed! The pointed patch works for me. My version can be discarded then.

Shawn

> 
> [1]
> https://lore.kernel.org/all/20261127-fix-put-work-irq-deadlock-v1-1-3aa66fe4f2c9@oss.qualcomm.com/
