Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E75606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 01:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKfbHFfg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KkWfMs6I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 122B210E389;
	Tue,  1 Dec 2026 01:46:52 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E53710E389
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 01:46:40 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B10Wq5S164625
 for <dri-devel@lists.freedesktop.org>; Tue, 1 Dec 2026 01:46:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=sm+VT9IxZr1SPKsdk6vx7pOA
 dT6D+hhqEyX33cyfAVA=; b=AKfbHFfgiqSBWJgaxA5X1f3exBTxRTkHB/A/VTvR
 NsK4Sha1uK0zVCwRAphFvwgNMZXGt707xDZGQitzFz+1T+4hHH8YOdtnY0c2lmJg
 18mze2f0EB8mKB3g8XLspXrBPkuC+3w2VxuPcAtXRmASDkHreuZSkrIY3ShOIebh
 Y1+AM66/GAhecKku5Jm1fjK9kFXhW1GznOSE78JwPHZ9eskOSW/kdvy7hpEQmhdi
 xyCyJoiyu/OKM7itgcoBQPkEw2U7zWXymjCZl8+vGyYVZIosuED+CCs9Wi7egyCU
 cU/wqRql66VdFaB+hFXAb3yTA9bIfBSTWLwk/yKXwxGfjw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0un49-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 01:46:39 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-386c3309469so8565615eec.0
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 17:46:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796089598; x=1796694398;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=sm+VT9IxZr1SPKsdk6vx7pOAdT6D+hhqEyX33cyfAVA=;
 b=KkWfMs6INT8Z+zUFAWU+NoMs+s8BaD4bVucyN8Vb6a5Rl4DMl936VyLhDKsmnSYD3R
 /rQV+5DoZHrB5mpDKMANIt+O2YGEsf+s1GC3wdT/UAaAjP83BU4vA7oyczOmGZIGBH8L
 SqT6zVhvmIlHdRskzois4Qs79GNwad6htMA7zyxyNvdaK7CHamaAi4sUBSQB9+psmr5a
 00pVoBkB9BhTW3hEzUQep78jJEb2IPIn6howQHlRUlYgsRWpreoK9uZrWESSrnMyIFfU
 HXYlbygazD9F0c0KtvQ3sjDSxWNOkCadeduC3VxY/dkwL1xPCDsHC/Q0UWa4kwOA2S+R
 nH8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796089598; x=1796694398;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sm+VT9IxZr1SPKsdk6vx7pOAdT6D+hhqEyX33cyfAVA=;
 b=S0nljl3Rr4NasPuBtswL7Hz21Y5UVh5kmtYLKIA7biUFQvB1YvtxKTNeRnfMdziGqt
 QeWSbJ0vscxBwmzDBiE1sB6RqS0tdjhNjVASTTGXiMkBgp9zwdBFg8K62MHQaSiAACgm
 zY/kblKHO+0I/z3gAmNsnW+Q6ESy5W6/ceYnuP1HAyNQcptoKKCYStcrl2r9BMUDN3f0
 HOdOQycwiljJ0+m0TCyiTJtpcJ7bMZV9x2u/1Z5aaKEBm9uF9OrKxHSLVErn/amGykwp
 7sEE9doUlwEuq9CJySHENSQsXfU6nusCz4287HVMJ5Aa1eFXo5g/4zUZuIVcEPMBkKsQ
 xVeQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGvu38W0j2ikO4FUHm4cHyFxMuxRIEFdJQm3Jx56rSA+uAni8/ftE4Xt47971vPq40k0bRV41vi+1A=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+spwX6MgU8jdgUBwSJvnrwVpijl4UbQ/ORzNZlDEDt8aJDXD/J
 bQFTjdyNdhRMKsMKQHZ59tGkiScvN1DfxQFvGDJIIA0AxB1Zp0mQ8w42/mUS/7sUlUUWLK8NwE6
 6gtYbbK+vH3RdQ98xsSsJZ+fhYPkBLM5l7hUb2K/pRtM1DLYz3PJdn24rCJiPHM/Zb3L+E0s=
X-Gm-Gg: AZFdTZcSzkmVuO9A+vIdcE5PpD2AuZitehFCk7/HchmpWzgRtFDcl3RbsUhUZmCfq80
 UZ5T4MbojeqyeEP7cVC3AqJn0Tqbv1VQm+RrxlDt1Y87JJdfG7fYL65ReUD2PIt95hvHkxZ3xth
 OK5aDsbHqHyCCc5Rlj0hRxGixjKBxKYj6b5CGOVhNKt6WqxTx9kUE4Qxprbn9d+BJdgUbBrNC+O
 uBeic6JN6UeFrI2pzN4jlG22uqUfkH62prHfKIkbtUiJKT5XPAJp2PcaPNLzGoNmyR29/RRwGin
 BIXZ1VTu6d/2gYLQefIwN6YstbLEmxHCX6k2eL8nbtye6RNr9WPauBfZ8XyIiYE0KduM5NXu56G
 yvz5Z4ANIuXhIb+9rFD5fmRPJTWbNbsKFFOh4OS26oLMUItCJxDq4R2AM7yuMb5xUojFz/X0ufg
 ua6ioGkHytCzZNVA==
X-Received: by 2002:a05:7301:2e30:b0:376:19bd:2af9 with SMTP id
 5a478bee46e88-3856c2c4a0dmr38160007eec.5.1796089598318; 
 Mon, 30 Nov 2026 17:46:38 -0800 (PST)
X-Received: by 2002:a05:7301:2e30:b0:376:19bd:2af9 with SMTP id
 5a478bee46e88-3856c2c4a0dmr38159966eec.5.1796089597786; 
 Mon, 30 Nov 2026 17:46:37 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385666e96bdsm96525176eec.7.2026.11.30.17.46.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 17:46:37 -0800 (PST)
Date: Tue, 1 Dec 2026 09:46:31 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
 Bharath Kumar <bkumar@qti.qualcomm.com>,
 Chenna Kesava Raju <chennak@qti.qualcomm.com>,
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org
Subject: Re: [PATCH] misc: fastrpc: make put_work scheduling lock-free
Message-ID: <aw4m92rfWsHbwKDR@QCOM-aGQu4IUr3Y>
References: <20261127-fix-put-work-irq-deadlock-v1-1-3aa66fe4f2c9@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-fix-put-work-irq-deadlock-v1-1-3aa66fe4f2c9@oss.qualcomm.com>
X-Proofpoint-GUID: ejGaS9BebajDfertelSCB6Fio0Ylc-fx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwNiBTYWx0ZWRfX6UE80FhjYKrY
 wAXwXQpGDEXhcknIeNXwOv42MXWVoQLecm5rM9xH8l0YtXjFyg7UgTX/GUuxhBpGTOqzpJhJbZ9
 Ly+Zl2FNPKJD2wQEOZHVMm/ba7wyReA=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0e26ff cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=nuBZ55paaMCq4FNzAmAA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwNiBTYWx0ZWRfXwbiS3sR+ELnp
 AvWKoLmO22FR7z5smdGR/Dy99EkjgXNKZ4VXB2nuJ9bNq5EDyW/Tan3mmilajpg+g/ejOXbIDr6
 PyobuqhpAoS/Na/DnpFzRXE/1zn3e0Y3yWfjmJeIXp+2Gqq3ZOijruDHKds7JBz3IoKtcFBqXnY
 nQSW0QirrZpBlI+0dogcmSr1a2lhbDdL1sJ8/fcFE+kE0QIKkfeoIBcppWa2KTU1XAwoAXZl1y8
 EBSd6J1jnoUQV5Luy2Mcl6D+3cKVtetP6BbdWfQNnti5blRrw6DiUd+LVruh2iIokbWZwlOfh/P
 I9SZcMjy8xwKEqZ5JpGyfoVylqNrvffWZJAoGaMDopjpRWw7etmlw5A1Rwe9LJXGz6YMflI/ZzP
 5R8Xgq/EXybIlhhlUBeOWEJEFvXmv5WZb1DqJevBTaeXgWxKRlsZAuI9kax1aQrLI76wmdVw7ZZ
 1js0rumH692/V2VLcqQ==
X-Proofpoint-ORIG-GUID: ejGaS9BebajDfertelSCB6Fio0Ylc-fx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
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

On Fri, Nov 27, 2026 at 03:34:09PM +0530, Vinayak Katoch wrote:
> fastrpc_context_schedule_put_work() guards the once-only schedule_work()
> with fl->lock. That helper is called from fastrpc_rpmsg_callback(), which
> runs in hard-IRQ context on the glink rx interrupt, while every other
> user of fl->lock takes it with a plain spin_lock() in process context
> with interrupts enabled.
> 
> If the glink interrupt fires on a CPU that is already holding fl->lock,
> for example fastrpc_context_put_wq() -> fastrpc_context_free() or
> fastrpc_free_map() running in a kworker on that CPU, the handler spins
> on the lock the interrupted code holds. The holder can never run again,
> so the CPU hangs with interrupts masked, an RCU stall is reported for
> it, and the system is eventually reset by the watchdog. It is easy to
> hit because schedule_work() queues onto the local CPU's worker pool, so
> the worker that takes fl->lock tends to run on the very CPU that
> receives the glink interrupt.
> 
> The same helper is also called by fastrpc_notify_users() while it holds
> user->lock, and ctx->fl == user, so a context left on fl->pending or
> fl->interrupted when the channel is removed deadlocks on the same lock
> there too.
> 
> The flag is only used to make sure put_work is queued once, so no lock
> is needed. Turn it into an atomic_t and claim it with atomic_xchg().
> Whichever caller sees the old value 0 queues the work; any later or
> racing caller sees 1 and does nothing. This makes the helper safe from
> hard-IRQ context and with fl->lock already held.
> 
> Fixes: 3f645f6884b5 ("misc: fastrpc: fix context leak and hang on signal-interrupted invoke")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>

It fixes the regression [1] on Nord I reported yesterday.

Tested-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Shawn

[1] https://lore.kernel.org/all/awz0TMG1-NdBWqyZ@QCOM-aGQu4IUr3Y/
