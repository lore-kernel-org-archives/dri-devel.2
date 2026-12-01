Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E86D606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:30:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UjkDrK3c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A258A10FFAC;
	Wed,  2 Dec 2026 09:30:26 +0000 (UTC)
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F3B010F7B5
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 10:49:18 +0000 (UTC)
Received: by mail-dy2-f9.google.com with SMTP id
 5a478bee46e88-3678f64d078so13278330eec.1
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 02:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796122158; x=1796726958; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sf1tG74bGYBEsZveviYvmaqSxSbnQyhRyYm4YMGtoH0=;
 b=UjkDrK3cVafI8ECBAC8VhCJiyTrZQNFxWha37zebMNTZBcjG9tCox1rsgKN4D99el6
 3rX0ZAIYomP3Dwq87JrApm3QsVc9LuSZIIKrfHYEMdB+eqlr5oXSKCay6nTlmO3AP2XW
 S35+OJie/y5nsj1nLUIhB4VD9pxDy+7kAhOEOK1uvAsMey5PLqJS8XYX32gS7XioNSMc
 5Fxb/I+0SifEn16lMXBgM6kvJeN8YDaGwTWWyuhPf4dv3BQJgJQSyGHafwvArdpZpc6c
 lLt6uIZ2WH91GGBxIHvlqoHWv+YAQ1jUDhjP5xdwgeksqueU8/+gs3HGbX4SZeztNzh5
 Yp0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796122158; x=1796726958;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sf1tG74bGYBEsZveviYvmaqSxSbnQyhRyYm4YMGtoH0=;
 b=CW7prpM9dnHnuwsARC4o3rqLeLkTLsxS9S50VyJD4aGuTx9CVM45Wh10FtT4kowEVd
 lYB3IpTiqBVJ2rPBlKL7VwsaUuCQylC6/SFQUgypvRWmM4grVfzddvCQDq+HTXBbU1DK
 KNnNY1/+r2sN6hlpAg0W2BruJ1nYPf9ej7tChr0vtPe0D74gygB2E9XN5ThcP9WKRaIe
 DRVwadEb/nHaHW5P5PFd94WFRb5jH3teWAYycWRciHKDSRJ9FEVPA8Zqlmi36fRXPNhE
 P+9DIYvcIPGmbs5u24lXZE3KhDmq4EsP4Xzrzhbm9seG5fYxIRVjQOd7IU82QpMJotMT
 2UyA==
X-Forwarded-Encrypted: i=1;
 AL+hErGEbu34+l6FNH4jroFbPLw05+KIW4R1YEtWOwxkD39Ps8hT/m91/fghdJFoJuja/n0lLqlG/QmpD4o=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+KwTezcjy2W5G+2MXfoch63evgqeOH3BTQ5xnuxPnqAjPnBJ4p
 FvhSBq/pXEIz5r5tuOBUNjGbBMFGC2GJv31C8cyISZmBaOYAf1K+hrE=
X-Gm-Gg: AZFdTZeTnDerE9lYi8f9ehuw8vFEDKqO2qrLJt5o+CT7i885i0PN2ByUgm4EDHvzwpr
 mDSpY5ZOp+9doNGESdtUbklW+W8v0kcCJjzDbz2/GWCoqytUxnSYDF1evFRZKIRViRMP3lnPvOr
 O6AryCdav3KwfmMNQWZPH16BT4CJIsILR+rAKe7uY5ojC4udTpz7C8/y/Ss1Vku11lE5dpTEK8p
 j3huByPK1WoGDddbXya3K3Nu9i02rY73cty8yI+gOQN/dYWUec5CAFl67dGwgtvikbrsC3Qcu3q
 BB9zYqgc2c9nhLRhujncrutdeHNItpTpZrR67S/DPy6rREcC2KApGqVME0gzpKLEWWyiDYCNeSb
 zXONat2VX1lpGmSJlIMZQsPzUgaMDawT/AhUK03kQ/Z4Qo92sKIgRF3d8cNpLK4cE9dlc1a02+I
 KoeR8IZllaeD1i9UBYUmhZcF28Swr3AhrTQkKQNbG0NQO/KbjxEHHU2ZgHxr5+vyzrQ4Ho+x0Ou
 HEl34v37GOEudJGZeem493mFneKOW8JczNJi+oWRnWxdeaNh/nM0J/pWzFazYkZIGB6EUJpYiIP
 AWkq2aZuLLOZpGLSzAc4
X-Received: by 2002:a05:7300:f789:b0:386:abe8:32b0 with SMTP id
 5a478bee46e88-386abe835b7mr30126252eec.8.1796122157364; 
 Tue, 01 Dec 2026 02:49:17 -0800 (PST)
Received: from localhost ([2a09:bac1:3680:40::243:9e])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386b9bdafb5sm74962060eec.9.2026.12.01.02.49.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 02:49:17 -0800 (PST)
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
Date: Tue,  1 Dec 2026 16:18:37 +0530
Message-ID: <20261201104847.46613-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261127-master-v1-1-f998ec22497b@oss.qualcomm.com>
References: <20261127-master-v1-1-f998ec22497b@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 02 Dec 2026 09:30:25 +0000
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 03:26:38PM +0530, Anandu Krishnan E wrote:
> 	/*
> 	 * Linked into cctx->users so fastrpc_rpmsg_remove() can abort us
> 	 * via fastrpc_notify_users() instead of waiting out the timeout.
> 	 */

I think this abort path currently deadlocks, and that the series makes
an existing bug much easier to reach rather than introducing one.

The work links fl onto cctx->users and then calls
fastrpc_get_info_from_dsp(), which goes through
fastrpc_internal_invoke() -> fastrpc_context_alloc(), and that puts a
ctx on fl->pending. So for as long as the query is outstanding, the
throwaway fl is on cctx->users with a non-empty fl->pending. That is
exactly the state fastrpc_notify_users() walks, and on this base it
does:

  fastrpc_notify_users():            spin_lock(&user->lock);
  fastrpc_context_schedule_put_work(): spin_lock(&ctx->fl->lock);

with ctx->fl == user, since fastrpc_context_alloc() sets ctx->fl to the
same fl it links the ctx onto. Same spinlock twice on one CPU, and
fastrpc_rpmsg_remove() is holding cctx->lock with interrupts masked
while it does this, so it is a hard lockup rather than a stall.

Vinayak's "misc: fastrpc: make put_work scheduling lock-free" fixes
that lock, and I think this series needs it underneath rather than
alongside: both are based on a9c48428cbd8 and neither mentions the
other. That patch now carries Ekansh's Reviewed-by and a Tested-by
from Shawn Guo, who hit the same deadlock on Nord and reports it
firing on every remoteproc stop of a DSP with an active fastrpc user,
so none of this is theoretical.

Worth noting how much this series changes the exposure. Today you need a
userspace process with an invocation in flight at unbind time. With
this series the driver itself has an invocation in flight on every
probe, for up to the full timeout, and the mechanism it deliberately
relies on to be aborted is the one that hangs. An unbind shortly after
bind would hit it.

There is a third change in this area now, too: Shawn Guo's "misc:
fastrpc: Keep compute-cb devices across channel removal", posted today,
reworks fastrpc_cb_devices_create() and fastrpc_cb_devices_destroy()
and adjusts both fastrpc_rpmsg_probe() and fastrpc_rpmsg_remove() --
the same two functions this series restructures, with overlapping
hunks. Together with the put_work fix that makes three changes in
flight against the same teardown path. It seemed better to say so than
to let it turn up as a conflict.

Second, a behaviour change I did not see mentioned. Before this patch
fastrpc_rpmsg_probe() called fastrpc_device_register() itself, from the
domain switch, so the device nodes existed by the time probe()
returned. Now probe() queues the work and returns, and the nodes appear
only after the query finishes. fastrpc_get_info_from_dsp() is a kernel invoke, so
fastrpc_wait_for_response() uses wait_for_completion_timeout(&ctx->work,
10 * HZ): on a DSP that never answers, /dev/fastrpc-* shows up ten
seconds after the device is bound. Anything that binds and then opens
the node, a udev rule or an init script, now races where it did not
before. If that is an acceptable trade it would be good to have it in
the commit message, since it is the kind of thing that gets bisected to
later.

It also looks avoidable for most domains. fastrpc_register_devices()
only consults the queried attributes for ADSP_DOMAIN_ID; for MDSP,
SDSP, CDSP and GDSP the result does not affect which nodes are created,
yet all of them now wait for it. Queueing the query only for ADSP, and
leaving the other domains registering inline as they do today, would
keep the new asynchrony confined to the domain that actually needs it.

Which leads to a question rather than a comment. The capability is
already queried lazily and cached in cctx->dsp_attributes behind
cctx->valid_attributes on the FASTRPC_IOCTL_GET_DSP_INFO path, so the
only reason to ask at probe time is to decide the ADSP node. Does
compute-capability vary by firmware image at runtime, or only by SoC?
If it only varies by SoC, soc_data already carries that sort of
per-platform difference and would settle it without the workqueue, the
throwaway user and session, the cancel_work_sync() dance, or the new
cctx->rpdev re-checks in fastrpc_device_open() -- 264 added lines to
learn one bit. If it really is per-image then that does not work and
the query is needed, but it seemed worth asking, and it is close to the
question already raised on 2/2 about dropping the domain_id handling.

Two small things:

checkpatch --strict has one complaint on 1/2:

  CHECK: Alignment should match open parenthesis
  +	data->cap_wq = alloc_ordered_workqueue("fastrpc_cap_wq_%s",
  +						WQ_HIGHPRI, domain);

And, pre-existing rather than yours, but in a function you are
restructuring anyway: fastrpc_device_open() publishes fl on cctx->users
and drops cctx->lock before kref_init(&fl->refcount) runs, so fl is
briefly reachable from the list with a refcount of zero. Nothing takes
a reference off that list today, so it is latent, but moving the
kref_init() above the list_add_tail() would cost nothing.

On the mechanical side, on linux-next next-20261127:

  git apply --check     clean, 1/2 then 2/2 in order
  make W=1 fastrpc.o    0 warnings
  sparse 0.6.4 C=1      only the two pre-existing of_device_id
                        warnings, unchanged
  checkpatch --strict   1/2: 0 errors, 0 warnings, 1 check (above)
                        2/2: clean

I have no Qualcomm hardware, so none of this was run; it is all reading
the code and building it. I may well have the firmware-versus-SoC
question backwards, in which case most of the above falls away.

Thanks,
Murali Krishna
