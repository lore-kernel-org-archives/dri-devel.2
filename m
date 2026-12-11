Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6EDD606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=jh99FaaV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5015910E061;
	Fri, 11 Dec 2026 07:49:59 +0000 (UTC)
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.154.155.102])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3AB4410E061
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 07:49:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=smail.nju.edu.cn;
 s=iohv2404; t=1796975375;
 bh=x9fME92VZHXt0TF5R+4B7FYvGfGRTs1lzRMP9GE8whY=;
 h=Message-ID:Date:MIME-Version:Subject:To:From;
 b=jh99FaaV0tC1xErmz+v2aOclxOYj8l2W2j0RGwIieepSDOXRWkHkov4rODufsuCQw
 Tf8eyrM/GN6ovOeG6HDLvLP8h+dhLwTOLsxidnGcLeT1pDZ0SYzUs9F7MZHV986KLe
 kOaMsQy/LS3FhgucpkSn1B9RGR3Qa9rPoV5ng14k=
X-QQ-mid: zesmtpgz6t1796975371t1aea09a5
X-QQ-Originating-IP: rYpKQF3+GJ7P4DwEYz/GJLKYp3MrO1hTL5QiXb3vaMQ=
Received: from [127.0.0.1] ( [153.3.21.110]) by bizesmtp.qq.com (ESMTP) with 
 id ; Fri, 11 Dec 2026 15:49:25 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 1073386367287018021
Message-ID: <23C9A70ABE24C39B+085a6fd6-a301-4d8d-b365-cc8f9aa88a4d@smail.nju.edu.cn>
Date: Fri, 11 Dec 2026 15:49:22 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/nouveau/uvmm: reject OP_MAP_SPARSE overlapping
 same-job OP_UNMAP
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
References: <9AFF213AF8BB1CEC+20261211045137.2865420-1-peiyang_he@smail.nju.edu.cn>
 <sashiko-outbox-262593@kernel.org>
Content-Language: en-US
From: Peiyang He <peiyang_he@smail.nju.edu.cn>
Autocrypt: addr=peiyang_he@smail.nju.edu.cn; keydata=
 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
 Jf2f8FkzVjySi3JGfg==
In-Reply-To: <sashiko-outbox-262593@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:smail.nju.edu.cn:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: OQNQM5UP8StMLnLgiU7+OvdzR1h5XmjYkIcy9bDMwdehTmKbPAmMYgLD
 SfIA9wndfWzzz9apfMfUMfEI/r6tax+gJG11beQVwCyXu8h0NxF6uCb4PQm+QZ8uIwhcwb4
 bbKnm65qP2qB7mfFK5dt0+E3CCaDM93r/LBv9h7xzq2Iz6SA4rdCOyfjsMSPGOizJX1ihXm
 mjnU5N+FKvfBB/lfXmK1c0hMzjxtCuqPHxKaydTx88XErjdMcML6EIt+2z3JehBed93WCNP
 NwdWz3/ZXeXHJkZhc7M0GPVaIeeuWM0T7Ox4C3uOHAgTUDkK3CAW3aofdHeFxCI3+crjpla
 uic7npW9Q4I3902kypHVra26fTbo7xTwIe/EZp/oKuizbIOgDqSIilDqx4q8ddhv1iPn0gE
 JABLuQ2TZ7pQlEDXMLYGfcmPG7Hlx2/c35qbNT028XZFGJpQj/7Loy12rBZf8v35lwgnBHW
 6MwyNjdJGgtTwXL+dDfGGnBpZrqYf88d1sV8hEAq1fizBAJelPSVVChWU92/a5DIQtgc/Hp
 2Wj0FKZO58HZtkcdzrdYzWydpKbSSd+U8FZkowYaPuH+SSJlgCb/BDeUQ7pLEsveIZnMlUQ
 P4UbPEElOCFkR4zlSBcXej99o0Sllevjn7MWR1GX0t0/+fwNx/AwgPbZj5qck0P5vXgXmiN
 TGnzm3VwyxmLBa4zPcNES06pVyQR8oah9Gp0riZcIbnefIOKmZ+1WnG8M9wjZS4nVPPD9GS
 Sut8B/TwA+xm/zMFaC5dTue0ZMF2D1Qr2U+vdXNgwMdG9DY6NI4HnNxpcbc5tuFhryn5IHY
 Oe5NpbSP8y4ZWMj8ki/uGRebAYOgHUNqvIBUSiOsocqcbx1Ga3iIAv07xlaV61O9NAl0j54
 ZXp6lWXipRSYyS3JmDqCYqomjhXwzzzKs6XJlEkaq/U55Z0KVgb9rsJSw0M/hrOZQnp7Xx2
 5FD6Gqg4aPyKHxHZsJ2hjOUJwaa1BQywvL/7MSx37Rr0AS0lVn81nsWVkxQmq8dEgwYf/uV
 yHLzgOCQOJNbV4DyAzclYke4qCuR1SDXJGuBABAQ==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0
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
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/11 13:06, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can this prefix walk turn bind_validate_region() into an O(N^2) loop over
> cur_job->ops?
> 
> bind_validate_region() calls bind_validate_map_sparse() for every
> OP_MAP_SPARSE op, and nouveau_uvmm_vm_bind_ucopy() copies req->op_count
> ops via u_memcpya() with no upper cap.  Even with no OP_UNMAP ops in the
> job, a large batch of OP_MAP_SPARSE ops walks the prefix on every op.
> 
> Because the loop runs under sched->mutex (held by nouveau_job_submit())
> without cond_resched() or a signal check, an unprivileged render-node user
> can trigger a prolonged unkillable CPU stall blocking VM_BIND submissions
> on the client, or a soft lockup on CONFIG_PREEMPT_NONE kernels.
> 
> Tracking whether an OP_UNMAP has been seen avoids the scan for pure sparse
> batches, and indexing preceding OP_UNMAP ranges in a temporary maple or
> interval tree would avoid quadratic scaling when both op types are mixed.
> 

This catch is reasonable to me. Will fix this in V2.
