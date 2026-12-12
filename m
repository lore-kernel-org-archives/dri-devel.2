Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D8B606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 22:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M51Doj7i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF59110E676;
	Sat, 12 Dec 2026 22:04:21 +0000 (UTC)
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com
 [209.85.208.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD7DB10E5EF
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 19:44:05 +0000 (UTC)
Received: by mail-ed1-f53.google.com with SMTP id
 4fb4d7f45d1cf-6b8977f2785so2633859a12.3
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 11:44:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797104644; cv=none;
 d=google.com; s=arc-20260327;
 b=oaOyzm+WtF/HZ/3q7hKYRHN7Irtj3YTWYeH4NEk0otmVj+HCuf1ZGZYJINib/DkZs2
 nEM8aRq0ZOFULD25EqDPnbt8MEm/M+wO1wflU/f+Wvkc8RU48C8To4Bt31J6tajgywGV
 DV/DpPsnEv7qA2feNzzOePxSDb8xFwDKwZQWZ0pxoC1GJxHIjyYqSHYk2+qPIcWj3UQF
 u9D4eSCfzJqy5I0FPTcWAWMYRUKRqRDruT2j1XKYAoD366qy9zBwygCrKFYeTU3mSUTF
 eC0XwilA9QlHUAxgWvfaT3TpX/2MBzRSQhQmPmY6U7eB6NaLacZryjfgeb+21pQwg3qf
 5EZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=nethcnEwDEbWL+JkPwjzTANdMW7lh12iKjOdfzWlRNg=;
 fh=F7odGUj+V3ub+rPh4guImBjqNieWSzzul69hR0+a5aE=;
 b=Tk89ZaEWBHQdaZSmgW2WXyd40vzdOjU1Stdi7TxgtTP6gryDP590YAO6CgyvWROvgl
 /Z3M7CwYuvvPFi9TcJbTqOTC1+YUh2LEU7h5SariUfKHLtvcTzZAb5MlOiXO1KYRPW6T
 K/s8620txRvJCuvR8SB1nqix5Re+xKwPH9nzu5sGzWgVqZ2LR7bG74uMA+EJGtVkm//Z
 8kkG37ifD5dUTTuTt4sBhLn3AIs7zgGQeKkjgZJb1EFqXfIShuMWmot3H/TL6tMANaXi
 bBn5Lx93wvHNbYb3aerjUcvyEcFkVSKuhCMA7JwaslQvMckIwDV8uUz6zb2VddbRuvoU
 xc4A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797104644; x=1797709444; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=nethcnEwDEbWL+JkPwjzTANdMW7lh12iKjOdfzWlRNg=;
 b=M51Doj7iJIp/a89CIiS5asDt3BDiyRCdCvNwLa4WGgRvhcQbZYUONc15GQ3kN+9/wT
 ilV/bVCjdGaYMAxFokndpSsFIx/tDCoRUWBtpb7lnf0uTRQXni3+jbQA1ZPAGGTh6CgV
 JlcUOE5itvBz3vEFlFiAyoMCEleCSeLqeP3hkSQKpSSc/FaT7PZik9C8rMKGEcIbiiXb
 HZqZmyiB5cexunnMP3p0wpU6FVZYt8nlRt2ctwVL9R7j6Kw3OZ80RUArtzXgj+8oTWQu
 OHD2PvoA4VGPE75ysdGqv+zXICLFqzzhyCDjNKXwcXZoOpYg622VjHeo/xckm5qmE7MG
 uoSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797104644; x=1797709444;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=nethcnEwDEbWL+JkPwjzTANdMW7lh12iKjOdfzWlRNg=;
 b=Q1a4MsPquA4KwxZgTYbgQSEmPka5k0cii36GXKwS2sweHF1X3VkXXGDbZ3XjP2J/Ok
 4TUMtNyJlyk6wXcIoPoqTM81yIDN07N2MlG12HjnBvr/hQ0C1A5DQRF16YNuQkuDc1up
 PQMHVbw6dP4KxfofZ9xyiWbEcS1h0Ue6vuc9vbsp1aMXYYnIz2QEiMhJTaBgJBn5vAfr
 +CR+qsRDGTp9tDXJs1Pt/GaESzNfX1gUoGSIqy2AKuNHlKBxLkx4b7XkegReyoBWnc5F
 INpYdLArsMwoULvpEPUY34BofNMPG4lqCQFtbukVSB8qhKnwmf+7aLusaH0YWMWwPu7k
 whIQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEM0eShsSbvBs9TqNoQfoUbbsgQ074ufy/8PazQxfGPFdtAhAEqevdyVt+wDrRklXvggAXxqeQtQDs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFEqPBVJFKUEjXnq1Au21m4miZXCpcxHDi3ndRIk2RuP0/O7sym
 ClFDT3itY1pYgfj9/Sqs0fNKT5sxbGj7Cz80pXDrcEsm9WCMFn4X9ASDXPAguFkuJzZ/rm9PWLy
 YpMMcTxEqDVH8zPLwLE2MoF8BILgoh0o=
X-Gm-Gg: AZFdTZdjtsqJEcHk1i21TUPkqw4+rDgx4Zk8sUDIt9TnhEOCy2owN1OYudHxDC0tI5O
 JQnkouRyicF7x4wNGIkZtJ94QQq8bNqwbFNW/HKizBWzvsuc3mGbSVrSEOcZ/S0WkMiZV78nA/u
 bkUframdNHDvgIt9bZfBc0tD6VWsFhCMQQ/+yeKdt8zQyczFaTSaErJQT7t6fLS4zrofpoUDH+7
 AjHgIztMBrPasv4MDjKyE/vJ3onRmB2uS5iAXuon0YDfkD5S/RBfPIkceEpwz4jsBAtuaZK18Je
 WaIFCu3GthL2A3kp8+A/RagrjVsmFWWNfO76SOQweObasct02U8+wFz6LfPGnCyoe0vOzqUy0ak
 LgkXVPNRwmTKIAx2A9osncJy5iflRzGm4isRnJDPYoRUFg/EJgdIN87kLO+mYcBioJbhZnzR92d
 j9TpnCtGCn5JTBvVw=
X-Received: by 2002:a05:6402:c515:b0:6bc:d93f:b587 with SMTP id
 4fb4d7f45d1cf-6c36c952f6dmr704269a12.26.1797104643832; Sat, 12 Dec 2026
 11:44:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210195937.1486041-5-rodrigo.vivi@intel.com>
 <20261210195937.1486041-6-rodrigo.vivi@intel.com>
In-Reply-To: <20261210195937.1486041-6-rodrigo.vivi@intel.com>
From: Javier MV <javiermv@gmail.com>
Date: Sat, 12 Dec 2026 16:43:26 -0300
X-Gm-Features: Aa3M54rVW0jq7Y-i0NZwXd-JKsVY7iwUn18Z9YUESm7ufD9EUhb9aWecOsGJV7A
Message-ID: <CAG6q6aWdKrGzGZ+hRbmVh+OyUKg1yumAMQUYQ1ZVKFoOkj9F9Q@mail.gmail.com>
Subject: Re: [PATCH 1/3] drm/i915/gt: Report request watchdog cancellation as
 a context reset
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 Tvrtko Ursulin <tursulin@ursulin.net>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Andi Shyti <andi.shyti@kernel.org>, 
 Ian Romanick <ian.d.romanick@intel.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Sat, 12 Dec 2026 22:04:20 +0000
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Rodrigo,

I tested patch 1 not as posted here but as it is in your unposted v2
branch (i915-watchdog-v2, commit 0b850694bd56), on ADL-P (8086:46a8, GuC
submission), kernel 7.3.8, Mesa 26.3.2, llama.cpp through Ollama, with
request_timeout_ms=500 for llama-server so that long prompts hit the
watchdog:

- 20 runs: all got VK_ERROR_DEVICE_LOST, none returned a wrong answer
  (without the patch, the same runs return wrong answers as success).
- 20 runs with the series "drm/i915/guc: Fix requests of a banned
  context never completing" (v5, posted today) on top: the same, no
  conflict.
- 300 runs with leak instrumentation on top and vkcube running: the
  same, and no leak.

If patch 1 is posted as in 0b850694bd56:

Tested-by: Javier MV <javiermv@duck.com>

One thing I traced in the 300 runs, which is the ordering that the
Sashiko review raised:

> + i915_request_cancel(rq, -EINTR);
> +
> + if (banned)
> + intel_context_ban(rq->context, NULL);

Your branch keeps the ban after the cancel. Once in the 300 runs (one
cancel each), a second request of the same context expired right after
the ban, and its cancel ran on the banned context. __guc_add_request()
then found the context non-schedulable with 40 of its 58 requests still
pending, and completed only the last one. That is the sequence of the
leak I traced on stock 7.3.8 and posted in that series' v4 thread:
https://lore.kernel.org/intel-gfx/CAG6q6aXhtEF8cHdYoPgYwneNp16LwCsE5F8xKgeOyZxa5xF-=g@mail.gmail.com/

This time it didn't leak: no engine reset landed in between, so the
late GuC disable reply still found the requests on the context's list
and cancelled them (47). In the traced leak, an engine reset had first
put them back in the queue, the reply cancelled none, and they were
never completed: about 7.5 GB held and a hung reboot. So patch 1 makes
the race reachable on a plain watchdog cancel, and that series is still
needed (its patch 1 makes __guc_add_request() cancel all of them),
unless the ban moves before the cancel. Its v5:
https://lore.kernel.org/intel-gfx/?q=s%3A%22PATCH+v5+0%2F2%22+s%3A%22banned+context+never+completing%22

Two smaller things:

- The instrumentation also showed 100 GuC resets of already banned
  contexts in the 300 runs. i915 skips those in
  guc_handle_context_reset() and logs nothing, so they don't show up as
  GPU hangs.
- Every cancel logs "context reset due to GPU hang", although there was
  no actual hang.

Traced with the help of Claude Code.

Thanks,
Javier MV
