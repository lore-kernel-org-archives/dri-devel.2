Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC7E606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:36:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BeM3CSNs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B64ED112939;
	Thu, 10 Dec 2026 09:36:26 +0000 (UTC)
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com
 [209.85.208.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA08510EC63
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 20:06:13 +0000 (UTC)
Received: by mail-lj1-f175.google.com with SMTP id
 38308e7fff4ca-3b03082c3d9so12617691fa.0
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 12:06:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796846772; x=1797451572; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L/jHpyCsQLXGRCxrF3S24OcfwBQ8lDD6cgCesdX6xEY=;
 b=BeM3CSNspHqYgFqAKMktkHGMaqYknBKDf7+r7pYr4hHJqgB/XiysXMqIe6LePS6Zo4
 ulZx0Qmk99v9BgXd+vUNnWCiSuEOcFswwKN1dpYylpjECk/bwv4NNUANedcB6IkU2QWa
 +DLwi86VHkg20ap5u0j4zqLuc4WyJ0WWnTU9wuJsKg0A06hWcXne9k/yUAfeTNL8FZqM
 75sqYGduslNRl3deCnT0q8rN7SimbBpnsP8MiGAsKxMu66ob58raWiELufnuOfkHzFqe
 WZLvBaLvLXHdT7Qvyn/RwobSUSMaPPpEJjLjq8At7/seTgkzuuPy3sxZoDPXjHi5BIz1
 fgXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796846772; x=1797451572;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=L/jHpyCsQLXGRCxrF3S24OcfwBQ8lDD6cgCesdX6xEY=;
 b=ZKvjljupm/Ir852q8SqKHpNPDWnLLG6+sNiVLxs6XAYxvnuyePzVPAviR1HM4/a4vM
 du3GoCtyuFqreNL8WN1hGZgPwk0b1AxomM6cEGrKHGiTUN+11rOoVIIGcjnsDPR+GVEY
 PJNzsuFgqv/KJh7jtRuCiYlBzw0oxA9b0IeCiuvywZkwPZGHxOv4Z0AgnJmklL8Dzd9N
 Zjy4i9YFxutlAoc5GY0zzTBg0l1bJ3ZyNDo75bhfmCL/c6VakBnaEEkkh9QmsRJ425SP
 XOJqxHi0RmdnL4RTRTcRwmqqvtAZ2ReXaxNsfloOTc9hwjMnH1DNQC+DYwGLF0pOHsdn
 Vc0g==
X-Forwarded-Encrypted: i=1;
 AL+hErFORFMIbWyTLfCVKbjpEyuggGEAHFrMXyiSMOk9KW/syMSyVfzJWHeBa/vIXZUQvrCK9wNBEf1TotE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFfPs7ch8he/q7u5bFu5aNr30JsbNn0T++29mAa47QfxeUf8uKA
 cWHOsgxETbm1RptBfWuwxfBU0ayvqD3u7kQOjASGH4vAVpxE9z0CfpYj
X-Gm-Gg: AZFdTZefJbxCBZb6yKOY4rB2V/2VNEk8fP7YMg5lhbuepHAR6rki/JhROS8XmRUbwCn
 Gs7s5bWkrl3h5UE79N6XE5cGSuGpxiagw14N6v4tQ2Bw+4NdwdVyjknk51tgMf7SPJdWwRCwnZ/
 VVHe27Cc812aYG9mNB6kR5GOD+LGAf+qh7nSiimc8okFMM40AEUerDbcIB9bSB95DXy1miRp3YG
 FPxgYDdlusDXclvCGpjC440YAQJXKlO6UTX6wBs2nnaaovK+ofVo/Kk/ul4Y2XhGFwuN2xZqI6l
 5vHllsfcy+ub/pu3a0QB6Sr75GIw2ZLKBbEOn7aSplJFu9Snq5NVBRb67JriimGtL4n3D7XSlU0
 GHAIauHTATCHCOY3CQLeWVtkrwLf/vVoMLBujWH3Z4OJIaeiYe6JwYNe9WMsaJqkTWGTQlM05hJ
 P4+2dZtZQUuvWVGixE7Kt2f2BM5dlthkwRmsMfhUwO00LnPiFLalsVl8cCJn4cBDjGRsGSmZhz3
 +Ar5rgyEHzCkj8AoLX32J8HYdb+6GGvnkZtm1NwCaQOntvmfB4kY0E5GwG74paqkLhy04P1OxIR
 pdr3F5R2/KNpgW8Xvd80TxERiEXqTk+NO/iJVyP2/2lvmXjAyTx28GVXSYPQHSVA0l4M31kGswS
 863J6OJG581mheHMb91yr1lLpeKS32+Qb6v9n8d0cdzRnVr1B0znEZi/WKPzsWScPFirCH4o0Ef
 PcsAb6NIUFZNwh3iApk2hoHkW6M4NQ400=
X-Received: by 2002:a2e:b88a:0:b0:3ac:e4cd:d824 with SMTP id
 38308e7fff4ca-3b044a76773mr8805681fa.25.1796846771662; 
 Wed, 09 Dec 2026 12:06:11 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b045851822sm6073271fa.19.2026.12.09.12.06.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:06:11 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] misc: fastrpc: Keep compute-cb devices across channel
 removal
Date: Wed,  9 Dec 2026 22:05:35 +0200
Message-ID: <20261209200535.4083406-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201084430.398721-1-shengchao.guo@oss.qualcomm.com>
References: <20261201084430.398721-1-shengchao.guo@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 10 Dec 2026 09:35:43 +0000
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 04:44:30PM +0800, Shawn Guo wrote:
> The memory of an exported dma-buf, of an invoke context and of the init,
> map and mmap buffers of a fastrpc_user is allocated against a compute-cb
> device. Userspace may release it only after the channel has been removed,
> e.g. when a fastrpc daemon closes its dma-bufs in response to the remote
> processor crashing, but fastrpc_rpmsg_remove() destroys the compute-cb
> devices right away.

I hit the same on an SDM712 phone (Xiaomi Mi 9 SE), without an exported
dma-buf. With "misc: fastrpc: drop the DSP-response reference on channel
removal" (5cb8f2410bee in linux-next, Cc stable), an invoke that is in
flight when the channel goes away no longer leaks its context, so the
context and then its fastrpc_user are freed after the compute-cb devices
are gone. Stopping the ADSP while a FastCV client waits in an invoke
with dma-buf (system heap) arguments:

  cma: 151 pages are still in use, not freeing CMA region!
  cma: 1024 pages are still in use, not freeing CMA region!
  Unable to handle kernel paging request at virtual address fffeffff7fffffc0
  Internal error: Oops: 0000000096000144 [#1]  SMP
  CPU: 1 UID: 0 PID: 8249 Comm: fastcv-test Tainted: G           O        7.3.7-sdm670-gb65b5a2fdccf #9 PREEMPT
  Hardware name: Xiaomi Mi 9 SE (DT)
  pc : dcache_inval_poc_nosync+0x28/0x54
  lr : arch_sync_dma_for_cpu+0x2c/0x38
  Call trace:
   dcache_inval_poc_nosync+0x28/0x54 (P)
   dma_direct_unmap_sg+0x100/0x228
   dma_unmap_sg_attrs+0x28/0x58
   fastrpc_unmap_dma_buf+0x2c/0x38 [fastrpc]
   dma_buf_unmap_attachment_unlocked+0x5c/0xb0
   fastrpc_map_put+0xa8/0x190 [fastrpc]
   fastrpc_user_put+0xd8/0x224 [fastrpc]
   fastrpc_device_release+0x134/0x174 [fastrpc]
   __fput+0xf8/0x2dc
   ____fput+0x14/0x20
   task_work_run+0xa8/0xc8
   do_exit+0x1f4/0x7d8
   do_group_exit+0x70/0x98
   get_signal+0x524/0x558
   arch_do_signal_or_restart+0xa4/0x13e4
   exit_to_user_mode_loop+0x78/0x14c
   el0_svc+0x78/0x94
   el0t_64_sync_handler+0x68/0xdc
   el0t_64_sync+0x198/0x19c

The same test without that patch doesn't oops: the context keeps its
reference, and the user and its maps leak instead.

This was on 7.3.7 with the five fixes from "misc: fastrpc: fixes for
v7.4" (all but 6/6) and "misc: fastrpc: make put_work scheduling
lock-free" backported. I couldn't test your patch, as that tree doesn't
have the fastrpc_cb_devices_create() rework it is based on.

As the channel removal patch is going to stable, it looks like this one
has to go there with it.

Thanks,
Andrey
