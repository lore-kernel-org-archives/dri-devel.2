Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2561606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 06:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Co0xL4+A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E001710E134;
	Fri, 18 Dec 2026 06:42:45 +0000 (UTC)
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com
 [209.85.160.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 927ED10E134
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 06:42:39 +0000 (UTC)
Received: by mail-oa1-f50.google.com with SMTP id
 586e51a60fabf-451a49abd8aso932175fac.3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 22:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797576159; x=1798180959; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=kdG0nYDlsFtvq3MYBOKj0/XF9djRgRce/r7xAihzu7c=;
 b=Co0xL4+A+s3lR/4MsooJ/f0gXsBNMdSYskYez8JOAK4uUDkMup0CHlV1BhlShibkDt
 9mUnw1Z0zdcZAarvrn9qIYtStfWeuMryb90l43xsw8Yj8IdvUGjd0rPWCvMSKxPqnYDM
 D7znjuYJB5fdyJn7StiUhAyFB+45gyBEGi2rF51SX8uQBXII9wNBETwcbMVZttrkBEH5
 eVcYh/OKyfm1kBsGj6txaypvjNL+Wg+3OsdNUtcdxE0OAaMPXPe/0h8ZB9yNHEAqylLB
 rDPQyvy0EJcKXLftNPEr4UzLflv6iX2/zGzdmKn7z3fapb0vhBqnLlt6xvlK40SxBF3T
 MdVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797576159; x=1798180959;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kdG0nYDlsFtvq3MYBOKj0/XF9djRgRce/r7xAihzu7c=;
 b=kmQ7g2W/y/Dqp9ZExs90UsD1u74mzXnTxLMWvoAe/IOpVO/wq7TPRVCQjhCFs4756R
 2e3vs1frgQgmb7UMgrN8ZdU4fze7cXd0Xkkm8kU+4v5CJ9w1z6hvaEQR8WKOJiMYuqu3
 oVR8CpDoF5V5l8HhUrLz//irNUrCZw4ag2juXne65XifDO26+Cspk12BDaVUIgkK0new
 rBghpAKdYy0z3kvTQR1uu5aQFDedMoU5vNH1u98CQQGpdmJTzmeEr/3xy+UDlWLmZK/d
 RQaOEeaq8zSK32UGjCF2tlWx34dJ9O5Vk9mjt444WUYcP7HiDye501R08ZvbiwYFNfNZ
 CP1w==
X-Gm-Message-State: AB4q+uGws4WYXvlD/eJZ7qcRxwxDtIM6ufzmLFjDQ/mR38+nve9VbqmG
 I/jIuQw+jSZnV++c65URxLiKFe3IzAMFdRXkT6rBpx0fkxeueStuBuXu
X-Gm-Gg: AZFdTZd7VHtTplgu7bWK7IFzlzP0odPl1AcY0/zSaxlwKf7A9bOBAgN/wDdojIveG/D
 GVg7z6c/RBMIrPNSt0ngFo8gJ8wU/H7ewJ7vIuSct7fOMkVkC2A/6uVEF6pbSkgPCpQsILMcjMT
 FQSiYSX22626n1MVqYhO5BqBGv4tGuMriz62grp2KOIbS9WY5iOROfJlbzXhZT8b2UjFzmcndAZ
 GuffIxJld+icxSozuDZULXAfrkBGxr2dLpG/HoG/NedK2ajwChhEAUBluSBHybGWdAxaDIoYLZP
 dZWlAUxrOWEFZLAn8dAvCJts83aB/VYHR0xdeg/IHxrAeARhL9eWLl3y3IIKHaXqSLHnGozpseN
 kX49PLi5BDj+toRR0tHUiS0STPdN3S/+pv/yk+TKwN+o9Z8c5waMLLGut/yF8k8vBusclqEDj54
 8TrNBOtAHbFAcQTjS81yw9xiVVWsrVRPqJLQkNFUZP8wloUynzIoBMvBTDZPv73EO28kMGxS7hu
 fY8DsemXic52hqPvmex3UN9BRbcuRTks2LmcrsQYp4xnigB6b33HGNcrHgj/PbgnnICV6BMfVFu
 LQrT0UTQYGTXbEM71oJ8V7DNePN3h/VQpOyKU2PKcI67s+MZSZJelxJwVHVqvhcoaRJKXWvq91X
 EpzjONHWE7vpO2D6TvtenGVtu37OO
X-Received: by 2002:a05:6870:1b05:b0:48f:e0e5:a1fe with SMTP id
 586e51a60fabf-50c8e5fc151mr3132972fac.50.1797576158672; 
 Thu, 17 Dec 2026 22:42:38 -0800 (PST)
Received: from ?IPV6:2600:8800:1aa1:b100:e4cf:20ee:96b6:8ea8?
 ([2600:8800:1aa1:b100:e4cf:20ee:96b6:8ea8])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506baa1810asm9481783fac.5.2026.12.17.22.42.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 22:42:38 -0800 (PST)
Message-ID: <c5957e58-802d-4a4a-9808-7f043e36ebda@gmail.com>
Date: Thu, 17 Dec 2026 23:42:36 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/vkms: Keep composition enabled for concurrent users
To: Aditya Tipre <tipreaditya@gmail.com>, louis.chauvet@bootlin.com
Cc: dri-devel@lists.freedesktop.org, oaroraetimis@gmail.com,
 hamohammed.sa@gmail.com, simona@ffwll.ch, melissa.srw@gmail.com,
 corbet@lwn.net, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261129210542.53757-1-tipreaditya@gmail.com>
Content-Language: en-US
From: Sidharth Saha <ssaha2000@gmail.com>
In-Reply-To: <20261129210542.53757-1-tipreaditya@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Aditya,

On Sun, Nov 29, 2026 at 04:05:42PM -0500, Aditya Tipre wrote:
 > CRC capture and writeback share composer_enabled. Cleaning up a writeback
 > clears this flag even when CRC capture is still active.

This also fixes a writeback-only case I ran into:
kms_writeback@writeback-check-output times out when writeback-fb-id ran
before it in the same IGT process. The previous job's deferred cleanup
turns the composer off while the next job is pending, so that job is
never composed. With a reference per job, it stays on.

Reproducer, on a freshly loaded vkms:

   kms_writeback --run-subtest writeback-fb-id,writeback-check-output

I tested on drm-misc-next (e46572d1a0d2) in an x86_64 VirtualBox VM
with IGT 45b7aef25, loading a fresh vkms for each test, with and
without your patch:

                                          stock      with v2
   reproducer (3 fresh loads)             fail 3/3   pass 3/3
   check-output again, same load          fail 3/3   pass 3/3
   full kms_writeback x3, one load        check-output fails every run;
                                          with v2 all 4 runnable subtests
                                          pass (2 XRGB2101010 skips)
   kms_pipe_crc_basic, then kms_writeback, then kms_pipe_crc_basic again:
                                          with v2 writeback passes and
                                          CRC still works afterwards
   rmmod right after writeback-fb-id x3   ok         ok

No warnings in dmesg. This also means the
kms_writeback@writeback-check-output entry in
drivers/gpu/drm/ci/xfails/vkms-none-fails.txt can go once this lands.

One note: the patch no longer applies cleanly to drm-misc-next. The
kernel-doc of struct vkms_output in vkms_drv.h conflicts with
9c01914eee08 ("drm/vkms: precompute the gamma LUT for every channel
value"). git am -3 resolves it automatically, so it's only context.

I ran the same tests on Oarora's series for the same TODO item, with
the same results:
https://lore.kernel.org/dri-devel/20261119-composer-v4-0-5973fc9296ee@gmail.com/

An AI assistant (Claude Code) helped me investigate the bug and write
the test script; I ran the tests myself.

Tested-by: Sidharth Saha <ssaha2000@gmail.com>

Thanks,
Sidharth
