Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AEE3606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IJc3ip9p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kTro39RA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BFEA510E9EC;
	Mon, 30 Nov 2026 08:10:00 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFD7210E595
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:09:48 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU5GhRm787195
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:09:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 VAa7nSBiXCPsewFnm9e1OUtntFE7TOzaThY+tDAZ+xU=; b=IJc3ip9p6BlphEma
 UiRQfJ5ybEYrgnxcz/uM9sAsV9WUFgd0C3AArRzykegG3aNtHj4NU+J5izi+2QO8
 FuYsfZho5cyrcTWDKygkiWrzR/hXGpYawmBBg7MWYFVWafQiDlqbJwfNv/Et/UNQ
 Gv0lB+MgJ4qgPGlXbB4chxgstak6xFn9XFoeNk22AjuTQxKVH9Ax2cg8WytoaV8u
 WHGjlmRiBj0Wn1oN2/dBxDwrD1NmvwwWiGPiQc7y6xOsdKv4IuyAlmxF+cnpJ0BV
 QikF2mPLpnpb6Z01zzb8rgxWwWOe1al9JuA/pc3EPw5B2vbvUxMXZ7k+RlBb03nH
 /4g2SA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89d5bw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:09:48 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f074b87307so69180585ad.2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 00:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796026187; x=1796630987;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=VAa7nSBiXCPsewFnm9e1OUtntFE7TOzaThY+tDAZ+xU=;
 b=kTro39RAaRJ1Ea3Rv7MzhaajwePYDICQtLbZ4G3/1LbrNeTXxrpSO26Xh6PtNYzYvC
 ODMHg9SaIh284wX8aAnI+hy+cdrZjGhn9hLyHv0zs3LW+doajUTbqCpKwyXEd6RPINS5
 Ev4U5FH+f0VbCJfbAVHo7CgjyBxWbKsJ1BOb/1PACYMfzZroUCE618nDIlOgcwm9tpkG
 4zjmrPzZgvbHsHAyXvcerabnNKRd9SCPtf7aKzjdg76w57J8PvT6Zy3sNQLPBTYPEmGS
 ml5eq02JBLxjLyPe5TZ5ZL0frO5saCNMaAfKoiedVe5/wSK7LFLK/ZJsDjPBMns0MvAz
 qwZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796026187; x=1796630987;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VAa7nSBiXCPsewFnm9e1OUtntFE7TOzaThY+tDAZ+xU=;
 b=W/EAsBpgGRP5yvN8qjBMFdbHEEniiv07LcTKVUZC7QNgvVBy1E12OF9oLq6/3VwrMD
 3/WQUf+jfSCtSvo0SAYAqNZ6E80EIwI/u/zItiv9Td9s/n4gtu0ty4yjaBrPzfPgOeN2
 iKD7vWhjrAdd6eK1+G0PrNkL8+v8FFQNc4p+zSxxxYMZ5rxpyxNe8BlpxNYFspLX1Ayd
 cGIFh7N+M20PtuKuVMb+7ZYCclnYK54GLHTxINlipBSqEppXFfiN6uh6huG4vKIYeybd
 n8Qssz9oufCYQkOTY4gZSO9rDknu4JXFSAb9cEFNXhJ9ofQJDxw4XByTJdfvb8ZmLofX
 3jNA==
X-Forwarded-Encrypted: i=1;
 AL+hErHPDJoDXXQNjTQmPH8AkS9mKsTcdBmlc3O2GIJWBw5Jk97zL6PttaQVPv2hPYh4VPxbfqNq4dw4mxs=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9WTc5tXr+PNBwO1BKKTd/nmo0lg0a1m0j1EuVJE6ND8krnOUCu
 wt5voYDPAaLMoOAEz7O15J3EQ3pn/nzPTeixqYn6h1sMH2pUhHluuj9BUeNFGgspIgiFbvcBVLK
 vZE0rg0nsnnfXeW77Q0U4Qj434j5gzeBsnVMhEivDGJ4kvL0b/iCeCHF0m3j6JgxANXFfNos=
X-Gm-Gg: AZFdTZfc+lXarLDAH4fSFC5l+uVDSjvrBtGkg/hQKXJJ5K7sz0KoEugYKL2xZxvojLR
 G/iopsP7OB1/hRIs0aq96B+2VAZyEn6dnZ90zyw4nR8n0tuadCvfCzVYD9oyguol2kJrralfUES
 XGMmZuqtJPXyB1Cfq6sL6MsLx0f2bzMqBdH9DiblBnTeGtly/V2i8hSY5hxSWevJZQe3Ik9RWO5
 ijUHTOHjcwsytOJ74nq7qXNmSaV5A9itfqZ6Qp0RLy0+GZjJshm9vejnUBs3+yC/o385/PL87wJ
 ESi2YVO9j16B9r7L6kGzT1toU08+S5zEtky1wl/fVGyaRXr6A0fTL07QIVLZcoXP//jf9PRZGKQ
 sCHV2REwmZwnpD6UA9tbpouhp8xrBx/uOY7IBaWr3HhhMRz1HJF7ZSq6aCFHSXt5medkZbC1kL+
 b3PQ==
X-Received: by 2002:a17:903:2b0f:b0:2e9:3ec9:5ad7 with SMTP id
 d9443c01a7336-2f03f18ad81mr335444365ad.39.1796026187588; 
 Mon, 30 Nov 2026 00:09:47 -0800 (PST)
X-Received: by 2002:a17:903:2b0f:b0:2e9:3ec9:5ad7 with SMTP id
 d9443c01a7336-2f03f18ad81mr335444095ad.39.1796026187096; 
 Mon, 30 Nov 2026 00:09:47 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03ee848c1sm160332745ad.10.2026.11.30.00.09.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 00:09:46 -0800 (PST)
Message-ID: <aaed1345-55f9-46b0-bb23-becf74acd745@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:39:42 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] misc: fastrpc: make put_work scheduling lock-free
To: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
 Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Cc: Bharath Kumar <bkumar@qti.qualcomm.com>,
 Chenna Kesava Raju <chennak@qti.qualcomm.com>,
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org
References: <20261127-fix-put-work-irq-deadlock-v1-1-3aa66fe4f2c9@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261127-fix-put-work-irq-deadlock-v1-1-3aa66fe4f2c9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: J5SOV-GMf12uEQk_x2HzkmGiiT5rXgvJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX84wUjMBg0WGz
 zol+5AfcqOH31vGMxDl9MyEvGwP6vGVfHGKnXFafj3hwBox1sHL/eLd29HZIm07LRoiFDBkfj3C
 Z/yqBy3QIs+j6JxkQoaHUxKNy4zVGjM=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d2f4c cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=nuBZ55paaMCq4FNzAmAA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX/04HxYjQMIhd
 bEEJNjTKylABJdGJ8YikYWX5Qw+LKwx/mct423ML3xrhHYmnWM7YKUf6HzQWp9Ba0vAKD30fMu9
 O3dG6qytfftN/V7VJsGwJ/p1FWHV0Afr0vgevoQ/aw5X1jr/WVBYvRCIzBaCgu2n4ivFhI+8ysm
 whzvYhMUwjAvqIDHcBa6rBVny/XCj3sad838MIQdfWHfx5z3pE9Eu/yNDQPhp6aLbEf3fuO/ecj
 rW30jsP/sNi5bidZDHIXVal9+bodg6FbSJwWlKOgp+hWPieC/aUO8QdAGSTvjvVtZhPN4TqBc8g
 JOkOWHSr37R1HqUSb3nimsfcMUIcNhqDvqGZYAj9ao1vcXbLhLkDXNPxprVoOpxvMtrjKLN8lYG
 AuVavGlOqw7kD5/Jm/6T4vyY59juO9f26aL1XueFSmrN6jzkovjRNTZvQyh++3dFEk090MeDVXh
 bziGO88kZfyNmCoPNAA==
X-Proofpoint-GUID: J5SOV-GMf12uEQk_x2HzkmGiiT5rXgvJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300032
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

On 27-11-2026 15:34, Vinayak Katoch wrote:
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

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
