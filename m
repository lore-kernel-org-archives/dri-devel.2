Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 484E4606A333
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rFlzvgGB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 85D47112E4A;
	Fri, 18 Dec 2026 08:34:45 +0000 (UTC)
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com
 [209.85.128.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C511210E6BA
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 00:26:58 +0000 (UTC)
Received: by mail-yw1-f171.google.com with SMTP id
 00721157ae682-8b7bec38038so13246377b3.3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 16:26:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797553618; cv=none;
 d=google.com; s=arc-20260327;
 b=dSe+fP60kb/4AppPdFY4161Y0TyRf5I827U46+YikDRPYLSEx6Hka7FBlE3JrFbX5n
 MRs2znCgFKmQnWGf612UWZRHSPFPuj4t8pbjH69UERDsAAsjB2yPCUo30X7/p6QAjwVw
 yRe3qexDn4uXqEJzZU5FlCSbD5OFMLrQv0A5dr3WhQz+N8/cMPFI2xH7Ile+CDuK6ZWj
 0oRxRvh/64iuo90Bu5RK5zi1V3LRs/n7bj+BnEzKmyHPCwnefEggwsDrQHEZY3coloxi
 Y7P5rmYmgvpAIaaOq2KOG3aoHnvrG5eO4YvY/el5dm4OVuLQz1hpt5Z62hfLAjoOYDua
 //EA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=E5KYYsEOQUYUQElBashoyOvTE4V2FJ2Tyj0Ha2lTYP4=;
 fh=ncOtQft7vOP/6ZfTguEMowAFHpKm8UMuzg4iUvGxtNk=;
 b=EAlXl+gKE3yj9PLnM7PrLK1cPd2DX5JrPrQIZipkcwrDNwVhC4m6lL159Vrf6iyLzW
 P9WY/FiKenMa5r/96cJhmS43UoahlNAceNStEUx6E0qWw4yKh/ckz93Xz7jQWnRpheOZ
 TI1h8K440dMi8VIeATuBHYvWxjjADI65d3KR6327xtB2MrWwW7uQwOLp72cPN58t2MN7
 SZPBVZ4fc1CTJTQlnPdHGVnZYECpw5+cghl+F8gYIFwaZrTBnt433h7r7MTIdSXB/vfM
 E3jbsORfB5t+kEBxsIXiu9D+e9Z50/up7TcfALNIT47Tg++q7V3FrFRLqah1GvlsaWPv
 4Jtw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797553618; x=1798158418; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=E5KYYsEOQUYUQElBashoyOvTE4V2FJ2Tyj0Ha2lTYP4=;
 b=rFlzvgGB6NVgS3dW0noRnFG/fJ+/VN0szxtdcRCvkLcfJL+NlPyImpDWWffjsPDPvs
 qlTxKPQOwwnw4HbuLbgT3kYSb7mJWoSbvJEuZeuEpG2StaCB7WBbP3X/mf+oZR4+xNBR
 7jw/QUxHWcaUirr79/HEPpdoZmIqvW/bfo8T3T+X9a2a9BpOl3IEphioIYOeCbfg32rn
 DZl2jHecG1eLdnZmV+lMaSrQXYmOfzjI+nhqOxUpHgqJPzOKYLlw/Gx+G6RrNpptu4Hi
 pcS+mvLeTZbUoUrmWvDqlhmFH47AMxVpHSlYKtpC0n9By7/Sn+aps1EHPYxcGV1Yvswz
 m+tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797553618; x=1798158418;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=E5KYYsEOQUYUQElBashoyOvTE4V2FJ2Tyj0Ha2lTYP4=;
 b=FckQ5KoeJOKeO4AdIEqCTHAOgsmhSbplUq9M+y0r0VOfg31vrWXBbN2Voe/FTEhUsD
 3/x4JplOOOUVyrL4LOGzmdIMtsbc4MaP1JbaoZdHQ4G5SBsxMI+0Rtlbvr5RLHOXTWxA
 q/ceLVoF4Xzwv8Ia6zStfaXOLwdjPzn28wZHkQRdk9EIXlFZ+vh7oevUm++CuS36j7x2
 OdQekEUG6ATiMDz66ntkr27nzMTUMUvU4IwgGalzkSK2n/nNehjkVKRdV1lXm5J88Wwj
 0sP7y3jowRCU/tgInoH/isP3wHn18JAj3mPGTfCTPlFJEtaoN5e8EnTNC8cXig3YrYXy
 caEQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFwMnpM6MROyVHcTlAcWHCSmjks2BzqQDQZYP/pqU126JGJsssQO4tPx2ANfK9MVwCOSEklfwlEJ5o=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHL8RkveqwC8rrqrUwFW8ACLotOYc+dpmVWg5v8mC2augk6LGyO
 SQIVi6D5ejDX8j0WaaIuqwF0nLzUhEaZ4Phts8YN48zr/zk3TbZsgxw+qnzVMF0IH+vIpUg6Bai
 z2FUdvukYeEKxsepyDKkDg80U+G8+p4I=
X-Gm-Gg: AZFdTZeZW9TtDgtTfcYbG8uScHq9+LNPHBb5jw8iOFLj2CPqi76smDdc9P39WPBE696
 u0oR7v12nPCKzaNI9Ge9lgBzKdKj5Y/HUERJrj4WYoW6Rr/dE07dYWVmroUeYn3Qa1Al4Deo6jT
 6EQgVdiQwydW3qQuPHs1Vl4M4Q6q3b/aSwNVFv2Rcw8pRXq9PyjlnKA2YvQ3RILQBtv58YzGRLV
 scUngjvJ6PxWpZGNGusnHCmWUYJg9yyTncq60Ec3GJW+DazMVCbOfk/pFezLVl3AWJN6DV4EahB
 qqfDbJinADFfSS2C7p8E6O8QHk0Iu+oD21GlMshMwqIzaClbDzruB/jIdNCc0YvUmZchQ40Kd0K
 nSZCe93+CByR4Pzk+3LTbWiZziGIOqpLRA6SENJPOHJE/JHdGywlsHWgQd+dtxzrUKXWvgjs6Tg
 0LEG0aFRrHXYlfijh3imCxIDTlLQzgJjXUJRnQur8O7BcEalTRIwmD7CGMI44dxhIHjBv7iFfgg
 rCCOPB90t6be89P1A==
X-Received: by 2002:a05:690e:1243:b0:680:bb68:28f0 with SMTP id
 956f58d0204a3-680bd5ec6f0mr1513373d50.77.1797553617510; Thu, 17 Dec 2026
 16:26:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Joel Winarske <joel.winarske@gmail.com>
Date: Thu, 17 Dec 2026 16:26:45 -0800
X-Gm-Features: Aa3M54ppki__AsIEWZ3FZY_m9DtpuBjgiZQzlqlKJO9euVXoN47NOd-DDPBjzgY
Message-ID: <CABKMkP+JCX7V_WPM4u4bVFU4ZKxeQY3Ax7nnLrMk9E5V8jMf5Q@mail.gmail.com>
Subject: drm/vkms: CPU lockup when one commit spans two CRTCs
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>, dri-devel@lists.freedesktop.org
Content-Type: multipart/mixed; boundary="000000000000d6626a0662dd9046"
X-Mailman-Approved-At: Fri, 18 Dec 2026 08:34:25 +0000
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000d6626a0662dd9046
Content-Type: text/plain; charset="UTF-8"

Hi,

A vkms device with two CRTCs (made through configfs) can hard-lock a CPU
when one atomic commit touches both CRTCs.

vkms_crtc_atomic_begin() takes the output lock with spin_lock_irq() and
vkms_crtc_atomic_flush() drops it with spin_unlock_irq().
drm_atomic_helper_commit_planes() calls atomic_begin for every CRTC in the
commit and only then atomic_flush for each.  With two CRTCs:

  begin(crtc0)   spin_lock_irq(out0->lock)     irqs off
  begin(crtc1)   spin_lock_irq(out1->lock)
  flush(crtc0)   spin_unlock_irq(out0->lock)   irqs on, out1->lock held
  <hrtimer>      vkms_crtc_handle_vblank_timeout(crtc1)
                   spin_lock(out1->lock)       spins forever
  flush(crtc1)   never reached

Seen on Fedora's 7.3.9-200.fc44; the code is the same in mainline,
drm-misc-next and drm-misc-fixes as of today.

Setup: one configfs device, two crtc/encoder/connector/primary-plane sets,
each crtcN linked from encN/possible_crtcs and planeN/possible_crtcs, each
encN from connN/possible_encoders, then enabled=1.

Reproducer (attached repro.c, libdrm): light both connectors in one
ALLOW_MODESET commit, then flip both primary planes in one commit, over
and over.

With the Fedora debug kernel (7.3.9-200.fc44.x86_64+debug), lockdep
reports it on the first flips:

  WARNING: possible recursive locking detected
  7.3.9-200.fc44.x86_64+debug #1 Not tainted
  --------------------------------------------
  repro/202 is trying to acquire lock:
  ffff88817e73d728 (&vkms_out->lock){-...}-{3:3}, at:
drm_atomic_helper_commit_planes+0x18f/0x1040

  but task is already holding lock:
  ffff88817e739728 (&vkms_out->lock){-...}-{3:3}, at:
drm_atomic_helper_commit_planes+0x18f/0x1040
  [...]
   __raw_spin_lock_irq+0x46/0x90
   drm_atomic_helper_commit_planes+0x18f/0x1040
   vkms_atomic_commit_tail+0x5e/0x250 [vkms]
   commit_tail+0x204/0x4b0
   drm_atomic_helper_commit+0x256/0x2f0
   drm_atomic_commit+0x20a/0x2f0
   drm_mode_atomic_ioctl+0x977/0xfa0

Without lockdep it hung a CPU while running our display tests on this
device:

  rcu: INFO: rcu_preempt detected stalls on CPUs/tasks:
  NMI backtrace for cpu 11
  CPU: 11 UID: 0 PID: 4678 Comm: homescreen_drm_ Tainted: G W
7.3.9-200.fc44.x86_64 #1 PREEMPT(lazy)
  Call Trace:
   <IRQ>
   kvm_wait.part.0+0x40/0x50
   __pv_queued_spin_lock_slowpath+0x283/0x3a0
   vkms_crtc_handle_vblank_timeout+0x26/0x130 [vkms]
   drm_vblank_timer_function+0xc9/0xf0
   __hrtimer_run_queues+0x118/0x270
   hrtimer_interrupt+0x107/0x200
   __sysvec_apic_timer_interrupt+0x58/0x110
   sysvec_apic_timer_interrupt+0x6c/0x90
   </IRQ>
   <TASK>
   asm_sysvec_apic_timer_interrupt+0x1a/0x20
  RIP: 0010:_raw_spin_unlock_irq+0x14/0x30
   drm_atomic_helper_commit_planes+0x1b1/0x330
   vkms_atomic_commit_tail+0x36/0xc0 [vkms]
   commit_tail+0xb0/0x150
   drm_atomic_helper_commit+0x158/0x1a0

Taking the lock with irqsave/irqrestore per output, or disabling
interrupts once for the whole begin..flush span instead of per CRTC,
would avoid it.  Since all output locks share one lock class, holding two
at once also needs spin_lock_nested() or a per-output class to keep
lockdep quiet.  Happy to test a patch.

Thanks,
Joel

--000000000000d6626a0662dd9046
Content-Type: text/x-csrc; charset="US-ASCII"; name="repro.c"
Content-Disposition: attachment; filename="repro.c"
Content-Transfer-Encoding: base64
Content-ID: <f_mxs8z7se0>
X-Attachment-Id: f_mxs8z7se0

Ly8gTGlnaHQgZXZlcnkgY29ubmVjdGVkIG91dHB1dCBvZiBhIERSTSBjYXJkIGluIG9uZSBhdG9t
aWMgY29tbWl0LCB0aGVuIGZsaXAKLy8gYWxsIG9mIHRoZWlyIHByaW1hcnkgcGxhbmVzIHRvZ2V0
aGVyLCBpbiBvbmUgY29tbWl0IGVhY2ggdGltZS4KLy8KLy8gdXNhZ2U6IHJlcHJvIDxjYXJkPiBb
ZmxpcHNdCiNpbmNsdWRlIDxmY250bC5oPgojaW5jbHVkZSA8c3RkaW50Lmg+CiNpbmNsdWRlIDxz
dGRpby5oPgojaW5jbHVkZSA8c3RkbGliLmg+CiNpbmNsdWRlIDxzdHJpbmcuaD4KI2luY2x1ZGUg
PHVuaXN0ZC5oPgojaW5jbHVkZSA8eGY4NmRybS5oPgojaW5jbHVkZSA8eGY4NmRybU1vZGUuaD4K
CnN0YXRpYyBpbnQgZmQ7CnN0YXRpYyB1aW50MzJfdCBwbGFuZXNbOF0sIGZic1s4XVsyXTsKc3Rh
dGljIGludCBub3V0OwoKc3RhdGljIHVpbnQzMl90IHByb3BfaWQodWludDMyX3Qgb2JqLCB1aW50
MzJfdCB0eXBlLCBjb25zdCBjaGFyICpuYW1lKSB7Cglkcm1Nb2RlT2JqZWN0UHJvcGVydGllcyAq
cHMgPSBkcm1Nb2RlT2JqZWN0R2V0UHJvcGVydGllcyhmZCwgb2JqLCB0eXBlKTsKCXVpbnQzMl90
IGlkID0gMDsKCWZvciAodWludDMyX3QgaSA9IDA7IHBzICYmIGkgPCBwcy0+Y291bnRfcHJvcHM7
IGkrKykgewoJCWRybU1vZGVQcm9wZXJ0eVJlcyAqcCA9IGRybU1vZGVHZXRQcm9wZXJ0eShmZCwg
cHMtPnByb3BzW2ldKTsKCQlpZiAocCAmJiAhc3RyY21wKHAtPm5hbWUsIG5hbWUpKQoJCQlpZCA9
IHAtPnByb3BfaWQ7CgkJZHJtTW9kZUZyZWVQcm9wZXJ0eShwKTsKCX0KCWRybU1vZGVGcmVlT2Jq
ZWN0UHJvcGVydGllcyhwcyk7CglyZXR1cm4gaWQ7Cn0KCnN0YXRpYyB2b2lkIGFkZChkcm1Nb2Rl
QXRvbWljUmVxICpyLCB1aW50MzJfdCBvYmosIHVpbnQzMl90IHR5cGUsCgkJY29uc3QgY2hhciAq
bmFtZSwgdWludDY0X3QgdikgewoJaWYgKGRybU1vZGVBdG9taWNBZGRQcm9wZXJ0eShyLCBvYmos
IHByb3BfaWQob2JqLCB0eXBlLCBuYW1lKSwgdikgPCAwKQoJCWZwcmludGYoc3RkZXJyLCAibm8g
cHJvcGVydHkgJXMgb24gJXVcbiIsIG5hbWUsIG9iaik7Cn0KCmludCBtYWluKGludCBhcmdjLCBj
aGFyICoqYXJndikgewoJZmQgPSBvcGVuKGFyZ2MgPiAxID8gYXJndlsxXSA6ICIvZGV2L2RyaS9j
YXJkMCIsIE9fUkRXUiB8IE9fQ0xPRVhFQyk7CglpZiAoZmQgPCAwIHx8IGRybVNldENsaWVudENh
cChmZCwgRFJNX0NMSUVOVF9DQVBfQVRPTUlDLCAxKSkgewoJCXBlcnJvcigib3Blbi9hdG9taWMi
KTsKCQlyZXR1cm4gMTsKCX0KCWRybU1vZGVSZXMgKnJlcyA9IGRybU1vZGVHZXRSZXNvdXJjZXMo
ZmQpOwoJZHJtTW9kZVBsYW5lUmVzICpwciA9IGRybU1vZGVHZXRQbGFuZVJlc291cmNlcyhmZCk7
Cglkcm1Nb2RlQXRvbWljUmVxICpyZXEgPSBkcm1Nb2RlQXRvbWljQWxsb2MoKTsKCXVpbnQzMl90
IHVzZWRfY3J0Y3MgPSAwOwoJaW50IGxpdCA9IDA7Cglmb3IgKGludCBpID0gMDsgaSA8IHJlcy0+
Y291bnRfY29ubmVjdG9yczsgaSsrKSB7CgkJZHJtTW9kZUNvbm5lY3RvciAqYyA9IGRybU1vZGVH
ZXRDb25uZWN0b3IoZmQsIHJlcy0+Y29ubmVjdG9yc1tpXSk7CgkJaWYgKCFjIHx8IGMtPmNvbm5l
Y3Rpb24gIT0gRFJNX01PREVfQ09OTkVDVEVEIHx8ICFjLT5jb3VudF9tb2RlcykKCQkJY29udGlu
dWU7CgkJZHJtTW9kZUVuY29kZXIgKmUgPSBkcm1Nb2RlR2V0RW5jb2RlcihmZCwgYy0+ZW5jb2Rl
cnNbMF0pOwoJCWludCBpZHggPSAtMTsKCQlmb3IgKGludCBqID0gMDsgaiA8IHJlcy0+Y291bnRf
Y3J0Y3M7IGorKykKCQkJaWYgKChlLT5wb3NzaWJsZV9jcnRjcyAmICgxdSA8PCBqKSkgJiYgISh1
c2VkX2NydGNzICYgKDF1IDw8IGopKSkgewoJCQkJaWR4ID0gajsKCQkJCWJyZWFrOwoJCQl9CgkJ
aWYgKGlkeCA8IDApCgkJCWNvbnRpbnVlOwoJCXVzZWRfY3J0Y3MgfD0gMXUgPDwgaWR4OwoJCXVp
bnQzMl90IGNydGMgPSByZXMtPmNydGNzW2lkeF0sIHBsYW5lID0gMDsKCQlmb3IgKHVpbnQzMl90
IGsgPSAwOyBrIDwgcHItPmNvdW50X3BsYW5lcyAmJiAhcGxhbmU7IGsrKykgewoJCQlkcm1Nb2Rl
UGxhbmUgKnAgPSBkcm1Nb2RlR2V0UGxhbmUoZmQsIHByLT5wbGFuZXNba10pOwoJCQl1aW50NjRf
dCB0eXBlID0gMDsKCQkJZHJtTW9kZU9iamVjdFByb3BlcnRpZXMgKnBzID0KCQkJCWRybU1vZGVP
YmplY3RHZXRQcm9wZXJ0aWVzKGZkLCBwLT5wbGFuZV9pZCwgRFJNX01PREVfT0JKRUNUX1BMQU5F
KTsKCQkJZm9yICh1aW50MzJfdCBtID0gMDsgbSA8IHBzLT5jb3VudF9wcm9wczsgbSsrKSB7CgkJ
CQlkcm1Nb2RlUHJvcGVydHlSZXMgKnBwID0gZHJtTW9kZUdldFByb3BlcnR5KGZkLCBwcy0+cHJv
cHNbbV0pOwoJCQkJaWYgKCFzdHJjbXAocHAtPm5hbWUsICJ0eXBlIikpCgkJCQkJdHlwZSA9IHBz
LT5wcm9wX3ZhbHVlc1ttXTsKCQkJCWRybU1vZGVGcmVlUHJvcGVydHkocHApOwoJCQl9CgkJCWlm
ICgocC0+cG9zc2libGVfY3J0Y3MgJiAoMXUgPDwgaWR4KSkgJiYgdHlwZSA9PSBEUk1fUExBTkVf
VFlQRV9QUklNQVJZKQoJCQkJcGxhbmUgPSBwLT5wbGFuZV9pZDsKCQl9CgkJLy8gVGhlIHNlY29u
ZCBvdXRwdXQgYXQgYW5vdGhlciByZWZyZXNoIHJhdGUsIHNvIGl0cyB2YmxhbmtzIGRyaWZ0CgkJ
Ly8gYWNyb3NzIHRoZSBmaXJzdCdzIGNvbW1pdHMuCgkJZHJtTW9kZU1vZGVJbmZvICptID0gJmMt
Pm1vZGVzWzBdOwoJCWZvciAoaW50IGsgPSAwOyBub3V0ID09IDEgJiYgayA8IGMtPmNvdW50X21v
ZGVzOyBrKyspCgkJCWlmIChjLT5tb2Rlc1trXS52cmVmcmVzaCAhPSBjLT5tb2Rlc1swXS52cmVm
cmVzaCkgewoJCQkJbSA9ICZjLT5tb2Rlc1trXTsKCQkJCWJyZWFrOwoJCQl9CgkJdWludDMyX3Qg
aCwgcGl0Y2gsIGZiOwoJCXVpbnQ2NF90IHNpemU7CgkJZHJtTW9kZUNyZWF0ZUR1bWJCdWZmZXIo
ZmQsIG0tPmhkaXNwbGF5LCBtLT52ZGlzcGxheSwgMzIsIDAsICZoLCAmcGl0Y2gsICZzaXplKTsK
CQl1aW50MzJfdCBoc1s0XSA9IHtofSwgcHM0WzRdID0ge3BpdGNofSwgb3NbNF0gPSB7MH07CgkJ
ZHJtTW9kZUFkZEZCMihmZCwgbS0+aGRpc3BsYXksIG0tPnZkaXNwbGF5LCAweDM0MzI1MjU4IC8q
IFhSMjQgKi8sIGhzLCBwczQsIG9zLCAmZmIsIDApOwoJCXVpbnQzMl90IGgyLCBmYjI7CgkJZHJt
TW9kZUNyZWF0ZUR1bWJCdWZmZXIoZmQsIG0tPmhkaXNwbGF5LCBtLT52ZGlzcGxheSwgMzIsIDAs
ICZoMiwgJnBpdGNoLCAmc2l6ZSk7CgkJaHNbMF0gPSBoMjsKCQlkcm1Nb2RlQWRkRkIyKGZkLCBt
LT5oZGlzcGxheSwgbS0+dmRpc3BsYXksIDB4MzQzMjUyNTgsIGhzLCBwczQsIG9zLCAmZmIyLCAw
KTsKCQlwbGFuZXNbbm91dF0gPSBwbGFuZTsKCQlmYnNbbm91dF1bMF0gPSBmYjsKCQlmYnNbbm91
dF1bMV0gPSBmYjI7CgkJbm91dCsrOwoJCXVpbnQzMl90IGJsb2I7CgkJZHJtTW9kZUNyZWF0ZVBy
b3BlcnR5QmxvYihmZCwgbSwgc2l6ZW9mKCptKSwgJmJsb2IpOwoJCWFkZChyZXEsIGMtPmNvbm5l
Y3Rvcl9pZCwgRFJNX01PREVfT0JKRUNUX0NPTk5FQ1RPUiwgIkNSVENfSUQiLCBjcnRjKTsKCQlh
ZGQocmVxLCBjcnRjLCBEUk1fTU9ERV9PQkpFQ1RfQ1JUQywgIk1PREVfSUQiLCBibG9iKTsKCQlh
ZGQocmVxLCBjcnRjLCBEUk1fTU9ERV9PQkpFQ1RfQ1JUQywgIkFDVElWRSIsIDEpOwoJCWFkZChy
ZXEsIHBsYW5lLCBEUk1fTU9ERV9PQkpFQ1RfUExBTkUsICJGQl9JRCIsIGZiKTsKCQlhZGQocmVx
LCBwbGFuZSwgRFJNX01PREVfT0JKRUNUX1BMQU5FLCAiQ1JUQ19JRCIsIGNydGMpOwoJCWFkZChy
ZXEsIHBsYW5lLCBEUk1fTU9ERV9PQkpFQ1RfUExBTkUsICJTUkNfVyIsICh1aW50NjRfdCltLT5o
ZGlzcGxheSA8PCAxNik7CgkJYWRkKHJlcSwgcGxhbmUsIERSTV9NT0RFX09CSkVDVF9QTEFORSwg
IlNSQ19IIiwgKHVpbnQ2NF90KW0tPnZkaXNwbGF5IDw8IDE2KTsKCQlhZGQocmVxLCBwbGFuZSwg
RFJNX01PREVfT0JKRUNUX1BMQU5FLCAiQ1JUQ19XIiwgbS0+aGRpc3BsYXkpOwoJCWFkZChyZXEs
IHBsYW5lLCBEUk1fTU9ERV9PQkpFQ1RfUExBTkUsICJDUlRDX0giLCBtLT52ZGlzcGxheSk7CgkJ
cHJpbnRmKCJjb25uZWN0b3IgJXUgLT4gY3J0YyAldSBwbGFuZSAldSwgJXV4JXVAJXVcbiIsIGMt
PmNvbm5lY3Rvcl9pZCwKCQkgICAgICAgY3J0YywgcGxhbmUsIG0tPmhkaXNwbGF5LCBtLT52ZGlz
cGxheSwgbS0+dnJlZnJlc2gpOwoJCWxpdCsrOwoJfQoJaW50IHJjID0gZHJtTW9kZUF0b21pY0Nv
bW1pdChmZCwgcmVxLCBEUk1fTU9ERV9BVE9NSUNfQUxMT1dfTU9ERVNFVCwgTlVMTCk7Cglwcmlu
dGYoImNvbW1pdCBvZiAlZCBvdXRwdXRzOiAlZFxuIiwgbGl0LCByYyk7CglmZmx1c2goc3Rkb3V0
KTsKCWNvbnN0IGludCBmbGlwcyA9IGFyZ2MgPiAyID8gYXRvaShhcmd2WzJdKSA6IDYwMDsKCWZv
ciAoaW50IGYgPSAxOyBmIDw9IGZsaXBzOyBmKyspIHsKCQlkcm1Nb2RlQXRvbWljUmVxICpyID0g
ZHJtTW9kZUF0b21pY0FsbG9jKCk7CgkJZm9yIChpbnQgbyA9IDA7IG8gPCBub3V0OyBvKyspCgkJ
CWFkZChyLCBwbGFuZXNbb10sIERSTV9NT0RFX09CSkVDVF9QTEFORSwgIkZCX0lEIiwgZmJzW29d
W2YgJiAxXSk7CgkJaWYgKGRybU1vZGVBdG9taWNDb21taXQoZmQsIHIsIDAsIE5VTEwpKQoJCQlw
ZXJyb3IoImZsaXAiKTsKCQlkcm1Nb2RlQXRvbWljRnJlZShyKTsKCQlpZiAoZiAlIDYwMCA9PSAw
KSB7CgkJCXByaW50ZigiJWQgZmxpcHNcbiIsIGYpOwoJCQlmZmx1c2goc3Rkb3V0KTsKCQl9Cgl9
CgljbG9zZShmZCk7CglwcmludGYoImNsb3NlZFxuIik7CglyZXR1cm4gMDsKfQo=
--000000000000d6626a0662dd9046--
