Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83987606A684
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 09:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZBKB7nz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8EB2410ED21;
	Sat, 12 Dec 2026 09:32:30 +0000 (UTC)
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F16FD10E2FC
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:39:43 +0000 (UTC)
Received: by mail-dy2-f6.google.com with SMTP id
 5a478bee46e88-33e48934fa8so234196eec.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797010783; x=1797615583; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=k8onISZRRyEqYZveCF4BLp4x8fIP7Me9+Pbxtk+Ts0w=;
 b=CZBKB7nzbmX8CcrNgdRkNFr4qlB3BxKTECBTWCvMGI4hhmI3WST1RU1E8Pabh3fT/a
 yzr1QhhXPETI6HM99WSPJvp7qrdaPfqgvhXoxI9GJOHmatdDlQntvLQwlxivd7HK90Pb
 mv+B2hKym7A+s/6eRgiq5fUkzGAvkDPDBozsird9H3F6Pxh8ierl/sgsM8OY4XVkWxUU
 j52fJw71PpeW+G7w6xWkAbky4eKaGlGxaPBbad2WvB2Wc9J3WmuS/IWvSnytKL6XPw/7
 0dHFFJpspndaOExyS5sHmkLSXaRh/ZeHlvqHALiF/zPudaRlXEQSOk3mS6fcI9kSSW1n
 0uZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797010783; x=1797615583;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=k8onISZRRyEqYZveCF4BLp4x8fIP7Me9+Pbxtk+Ts0w=;
 b=omRyuLN/t07IeVaSN6c6zBHCjE/wq3sa2VK7ak0w5xud9/wwsjUVEQYwW+72sLqIoe
 xoQGVpJqv0YDsAKKRAxWS0MobbHIPc6i1QAClCFiBEj/dBHup7zoGTC02nz6Ay1xjqAX
 gstpccRRUGCTpL8DEvnfZYtEdkaNkl85UEBV8jK833nJrn0TKRZXqH2kac3hNkMdXPK+
 43XMR2BiXASA7OVRqhCBnnAickJ2yTM0u+9jf9puC3r6Nckzm7Gfngib4N4gLEv6XaNH
 zwB6agJbexj+TzfOSRFLN0Y9+I/9bKsdW6qoP10FSg2hPOym64hisE03fF0xScHIe8cf
 Hsdw==
X-Forwarded-Encrypted: i=1;
 AL+hErHBS+6uazgaP90FEycjT2YufaFCH0svXmTH9G1EHt2x8EfndHurcl78i9O3H91zQG74JHvgtwrK0W0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHJ03Pg/ahS7mSUvYCenK5nJhzHuyBuHDFyLb1ygbzd0Ru38ktK
 Z/jGyAkTS7+XJqiE6B5ZS04zqFnGVKuFF1Uh2CEsJeZXyHH5ZkGLEMM=
X-Gm-Gg: AZFdTZfJ6Kj2v1vtzNZjIjTBEpNjWucec+umm8sstWfkl2ArlR3Fni1dTantnumu1ma
 3dCarPzofHA+iYm89CXOTBNpzhgeqIiu4rnrJtwKGjBABE4VsxoW48a8akpXjkSbSWxCMuE6idO
 Xkr0+f+ojL4NYQnDzgea226IPVI65JjpipMp4jy1fgBYERSi7CI8vZSuFSNhHAB0BGjvAArUdR7
 OQ5i6fJJikQZVRUKsaidepB/vVncudBsGLELKmtXBTCMoKINVGrHZGWrfazqX78KTJayWot6rdD
 20k8ZmKTxnKA3KGWvimvnxau5H7BbHdnlzJQzlA3M5e3Hk5kwTJaN9RMw7k9KG4JwhgRQHMLGPN
 ZFOMyi9cAH6pfiTATvqqU10q6yX7r74VHcecgOBSI0mY0BxxuTSEBtjcGl4m0pR6GeKwNVBCFpS
 qUmkszN+chAzd8IRkeg3FX4m3fIyG82p3ZYaqtpPgscKdmxvan4ABNbHi8IwdoAsAUdKqNhdxaO
 JLoah6OpT14mr5khqN3LVVagVbvtywlbK1rlGPrdunZA1/rvJ+v2JPfp8MtCE8uYz/Cx+GewOGs
 wk5H6JuavPvwQiUXvqa10w==
X-Received: by 2002:a05:7300:1911:b0:389:e21a:d976 with SMTP id
 5a478bee46e88-389e36c2f14mr3379834eec.35.1797010782822; 
 Fri, 11 Dec 2026 09:39:42 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:108::242:99])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389e77b9345sm8105644eec.24.2026.12.11.09.39.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 09:39:42 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
 Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 quic_bkumar@quicinc.com, quic_chennak@quicinc.com,
 dmitry.baryshkov@oss.qualcomm.com
Subject: Re: [PATCH 1/2] misc: fastrpc: query the dsp capabilities during
 probe time
Date: Fri, 11 Dec 2026 23:06:53 +0530
Message-ID: <20261211173701.19260-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211170726.3263052-1-anandu.e@oss.qualcomm.com>
References: <20261127-master-v1-1-f998ec22497b@oss.qualcomm.com>
 <20261201104847.46613-1-muralikrishna2444b@gmail.com>
 <20261211170726.3263052-1-anandu.e@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 12 Dec 2026 09:31:55 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 10:37:26PM +0530, Anandu Krishnan E wrote:
> Agreed, this is a real deadlock and not just theoretical given how
> often the probe-time query is now in flight. I'll rebase v2 on top of
> Vinayak's "make put_work scheduling lock-free" fix rather than trying
> to work around it here.

Thanks, that sounds right. If v2 depends on it, naming that patch as a
prerequisite in the cover letter would help whoever picks the series up.

> I'll scope the async query to ADSP only in v2 and have
> the other domains continue registering inline as before.

Thanks. The ADSP node will still show up to ten seconds late on a DSP
that does not answer, so a line about that in the commit message would
still be worth having.

> Worth mentioning: we have several more capability-dependent features
> planned on top of this series, [...] those follow-on features can just
> consult cctx->dsp_attributes instead of each one re-deriving or
> re-querying capability on its own.

That answers my question, thanks. It would help to say this in the
commit message too, since otherwise the next reviewer is likely to ask
the same soc_data question.

One thing to check against the ADSP-only scoping: if the probe-time
query only runs for ADSP, the other domains still fill
cctx->dsp_attributes lazily on the FASTRPC_IOCTL_GET_DSP_INFO path, so a
follow-on feature on those domains could not assume the attributes are
already cached at probe. That may be fine for what you have planned, but
it seems worth deciding before the follow-on work depends on it.

I am happy to apply and build-test v2 on linux-next when it is out, the
same way as before. I still have no Qualcomm hardware, so that would be
build and static checks only.

Thanks,
Murali Krishna
