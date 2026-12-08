Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13BED606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJsAlP0D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 346A910FBFB;
	Tue,  8 Dec 2026 15:44:02 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1557810E57D
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:43:55 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4a56e05568aso11288985e9.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 03:43:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796730233; cv=none;
 d=google.com; s=arc-20260327;
 b=eBsWEC/webSe4NFUoUKiKrUvfFaNJuVgY57Y1cDgccj2SOPnHy2ZTORm2v+5hhZvxg
 vVVh+xfWNeOBxUmELOZLpVeLPcXpbEdEAxHr8576D1sPnnync0nO/aKJljZwCEi/Glov
 YQ4WvZIY2d49OVx7LSnoDtgc2u+Dj1v84A0q03wHS56skzToIJ7AJ56i89yACduPFHod
 BR42p9etTWPU4IwrwPsaZ/Gfb5Fj7qXzj5QnH1NyDbPiKFp5rLf+IW0yYxE/xSn8GSXP
 Pdg/c19PRLo+mnuIi6OhWtybqPkArQY/gdMThogwV6LjjuFcZ0sj4Goz8Qm7if8xZDoY
 707w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=knJbise9te59SO1oJcveXi+uCB18UTaqtzWs6GF2BiY=;
 fh=Nwj4vicD5Po/S2LkLbIJcPoSfLJLoNFXmhtGhvEmLvw=;
 b=MaAqXuSPFhUc7QVgz9R991dyV3dhnb6AfQX08xxxlSzdp0isFlzUvZRJqDe13csiwn
 RBePWWs1+SCzzful7mDgutSPkveGCqpfDvop7lGiGWVBIA4dA8y92qVAFEWi8r4vX8PI
 3ODrD7s3Mm5W/Yr5lwIzy4RibBxJhxe0yDC6e4umJ/OmYAaJp9NskXO1AImXBBXwh75w
 Kh3d8GdSINxN+ycaUQ0QOX37cLAbdpkAyZimh3URWh+2FPofkRTCdzmd2eIS7fMUMfhZ
 WBlPxhl0zG+/5pYiPR8C4ZVctm6itLXMeikaTA28BqyUvh7/ONFhh4YQpgrGfLYMD+B8
 SyqQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796730233; x=1797335033; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=knJbise9te59SO1oJcveXi+uCB18UTaqtzWs6GF2BiY=;
 b=gJsAlP0D8p7cb4FqKTxnEda9WHBDtxyrtW1bTANPqwBqLmgf3pv/f/DyVRkB+E1fMr
 gefhO1WF+wbPRsq+Qm6hdXjf0vb854/zoqsD+7ZqS6ct4TiLKD9VOQUdE55uG38Uu5mH
 IDzkARCzKZNIYbhzZDnKBw551Ym6rnKHW0+kW2Mv2Z+v+qBCjIT+DTqWICEbIYqa8Qw8
 fQN56n0ynG1D6yWKm1qi4DuFlyQUQXkyCoyLXcppFQ+L+d7oyxlWQEUvlUJN1dWOXYPF
 UhQoM9fM2INAe/kskgFrVpa3pC0DNI7lF1Mvau9ZGM+XdcTSt6kYMUbnxLC3uo3E8AwZ
 xtlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796730233; x=1797335033;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=knJbise9te59SO1oJcveXi+uCB18UTaqtzWs6GF2BiY=;
 b=p71Rli2v+LIwHjEKFEYJlIizyVK8CoMdARXgaLNF/s3LNhBCM7nBHiyqfZB8iiH68X
 bVhcdeY72JkYFNzjxCOx0gpQ+vHivXtjFqW25eNyRFaSYE+XzmP1rPak3hs0F2zcP0/3
 y08ApeFk8+LghnodFI/bwT2WOUEzAv3Xc0D4I6KQp1FehhvXUBt5nfXRamFSQQlmDYhV
 anhTpvHAkLgrLSKvabrAAsuflANMUJPDodbeq6bEmdJ5ovtkXfydbAqaojVjxAW/u+22
 IOE2jYpROzuCVvCBDTzGvaPXASb4fR6YEqO8Zi4ESM4IfIMdJj1Wq8ppa6cqcmbII2Od
 cGAQ==
X-Gm-Message-State: AB4q+uE2Cv2i/MPqwp/YjGyAs7pjqb1NZVwvE45fQWOLNG8QO9hIemSq
 CnTIedZ05dQHZwxihvO3vi+pUdqVCqtonZZ342ACT0E/SThm50NJVLHFS7PPNa8setAJnYwMOsI
 Pv4TTw0Frae/INjsiHCa6BpkuLWt2gCw=
X-Gm-Gg: AZFdTZc+ZX89YAWsU9M50bv+NmYBdt8MeN0JzKVzNcUlfjNEna5Vuh9voZDYxpycPL5
 F2ANUCIsJC3Io8VT0a3Y3zKnf1pBYHA+Rap0Ur6qrzhmcw9R99WFGoZi6866T9COczKAKwNQAA6
 YNztqiKdVKLr4otAGsi9X78t6ChoMGODptnlscH304CIGWEyjEI2/teY/aQwpPhXorowgwdiDCj
 jx/t5hzUCvfj7RG5C95uUkcs0KdPuIWYeaufJlJPPztuOLcmITCJGTn0Q5yqqkRgYpjWDNbIW+w
 tG3LkkuAvr5y3qeaT67LqZj32jvLHhDFeMB+5aGJB3/FRpsJLMHl5ZXnLYSWHXd7UM9plRXWy1x
 hypjOFhvPWhW5y6JOJU2oBOiQGZFAosHSamwSRQ7JQcOHJ+oJ9rgIoV2qeTkaFURdw4y5bn2XKX
 5MJsZyasD8y+qf5lSYVMg/tnXtSvtJAtyHNMXS8P2D
X-Received: by 2002:a05:6000:2410:b0:490:540:f95f with SMTP id
 ffacd0b85a97d-4d430450329mr23893914f8f.5.1796730233172; Tue, 08 Dec 2026
 03:43:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?B?67CV7IOB7ZiE?= <z2ad0nam@gmail.com>
Date: Tue, 8 Dec 2026 20:43:41 +0900
X-Gm-Features: Aa3M54q2jxaHA0Jo0vnNunMFxRVnwhTDDbdg0xiVBtVxXlM8DJlEIW87CfjtATo
Message-ID: <CAJ3pJaVq1i3XGAzQOgiR8dbUFv9sLqu5F5FcjgMHRuV7By2Grw@mail.gmail.com>
Subject: [PATCH] drm/virtio: do not release fd 0 when execbuffer setup fails
 early
To: airlied@redhat.com, kraxel@redhat.com, dmitry.osipenko@collabora.com, 
 gurchetansingh@chromium.org, olvaffe@gmail.com, 
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, 
 simona@ffwll.ch
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, 
 linux-kernel@vger.kernel.org
Content-Type: multipart/mixed; boundary="0000000000004e5ee606621ddb89"
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:14 +0000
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000004e5ee606621ddb89
Content-Type: text/plain; charset="UTF-8"

Hi all,

This patch stops a failed virtio-gpu execbuffer from releasing the
caller's file descriptor 0, which happens when virtio_gpu_init_submit()
returns early before out_fence_fd is set and leaks the file on fd 0.

The patch is attached as a plain text git format-patch file, because
Gmail web turns tabs into spaces inline. It applies with git am on
drm-misc-fixes (10e698163e92) and on mainline (36727e33dc6a).

The reproducer is a short Python script that runs as an unprivileged
user. I can post it if that helps with review.

Thanks,
Sanghyun Park

--0000000000004e5ee606621ddb89
Content-Type: text/plain; charset="US-ASCII"; 
	name="0001-drm-virtio-do-not-release-fd-0-when-execbuffer-setup.txt"
Content-Disposition: attachment; 
	filename="0001-drm-virtio-do-not-release-fd-0-when-execbuffer-setup.txt"
Content-Transfer-Encoding: base64
Content-ID: <f_mxemrph30>
X-Attachment-Id: f_mxemrph30

RnJvbSAyNmI3ZjE0ZWNkOTU5ZmY2Mzc0ZThjNTc5MzVjYTVkZmY4YzY5MjFkIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBTYW5naHl1biBQYXJrIDx6MmFkMG5hbUBnbWFpbC5jb20+CkRh
dGU6IFR1ZSwgOCBEZWMgMjAyNiAxMToxMzowOSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGRybS92
aXJ0aW86IGRvIG5vdCByZWxlYXNlIGZkIDAgd2hlbiBleGVjYnVmZmVyIHNldHVwIGZhaWxzCiBl
YXJseQoKdmlydGlvX2dwdV9pbml0X3N1Ym1pdCgpIGNsZWFycyB0aGUgc3VibWl0IHN0cnVjdHVy
ZSB3aXRoIG1lbXNldCgpIGFuZApvbmx5IGxhdGVyIHNldHMgc3VibWl0LT5vdXRfZmVuY2VfZmQg
dG8gLTEuIFRoZSB0d28gZXJyb3IgcmV0dXJucyBpbgpiZXR3ZWVuLCBhIGZhaWxlZCBmZW5jZSBh
bGxvY2F0aW9uIGFuZCBhIGZhaWxlZAp2aXJ0aW9fZ3B1X2ZlbmNlX2V2ZW50X2NyZWF0ZSgpLCBs
ZWF2ZSBvdXRfZmVuY2VfZmQgYXQgMC4KdmlydGlvX2dwdV9leGVjYnVmZmVyX2lvY3RsKCkgdGhl
biBqdW1wcyB0byBpdHMgY2xlYW51cCBsYWJlbCwgd2hlcmUKdmlydGlvX2dwdV9jbGVhbnVwX3N1
Ym1pdCgpIGRvZXM6CgoJaWYgKHN1Ym1pdC0+b3V0X2ZlbmNlX2ZkID49IDApCgkJcHV0X3VudXNl
ZF9mZChzdWJtaXQtPm91dF9mZW5jZV9mZCk7CgpUaGlzIG1hcmtzIGZpbGUgZGVzY3JpcHRvciAw
IG9mIHRoZSBjYWxsaW5nIHByb2Nlc3MgYXMgdW51c2VkIHdoaWxlIGl0cwpmaWxlIGlzIHN0aWxs
IGluc3RhbGxlZC4gVGhlIG5leHQgZGVzY3JpcHRvciBhbGxvY2F0aW9uIHJldHVybnMgMCBhbmQK
ZmRfaW5zdGFsbCgpIG92ZXJ3cml0ZXMgdGhlIHNsb3QsIHNvIHRoZSBmaWxlIHRoYXQgd2FzIG9u
IGZkIDAgaXMgbmV2ZXIKcmVsZWFzZWQ6IHRoZSBzdHJ1Y3QgZmlsZSBhbmQgZXZlcnl0aGluZyBp
dCBwaW5zIHN0YXkgYWxsb2NhdGVkIGFmdGVyCnRoZSBwcm9jZXNzIGhhcyBleGl0ZWQuCgpUaGUg
c2Vjb25kIGVycm9yIHJldHVybiBkb2VzIG5vdCBuZWVkIG1lbW9yeSBwcmVzc3VyZS4KZHJtX2V2
ZW50X3Jlc2VydmVfaW5pdCgpIHJldHVybnMgLUVOT01FTSBvbmNlIHRoZSA0MDk2IGJ5dGVzIG9m
IHBlci1maWxlCmV2ZW50IHNwYWNlIGFyZSB1c2VkIHVwLCB3aGljaCBoYXBwZW5zIGFmdGVyIDUx
MiBzdWJtaXNzaW9ucyBvbiBhIHJpbmcKdGhhdCB3YXMgZW5hYmxlZCB3aXRoIFZJUlRHUFVfQ09O
VEVYVF9QQVJBTV9QT0xMX1JJTkdTX01BU0sgd2hlbiB0aGUKZXZlbnRzIGFyZSBub3QgcmVhZC4g
RXZlcnkgZnVydGhlciBzdWJtaXNzaW9uIG9uIHRoYXQgcmluZyB0aGVuIHJlbGVhc2VzCmZkIDAg
b2YgdGhlIGNhbGxlciwgc28gYW55IGNsaWVudCB0aGF0IGNhbiBvcGVuIHRoZSByZW5kZXIgbm9k
ZSBjYW4gbGVhawphbiB1bmJvdW5kZWQgbnVtYmVyIG9mIGZpbGVzLgoKU2V0IG91dF9mZW5jZV9m
ZCB0byAtMSByaWdodCBhZnRlciB0aGUgbWVtc2V0KCkgc28gdGhhdCBldmVyeSBlcnJvcgpyZXR1
cm4gbGVhdmVzIGEgdmFsaWQgdmFsdWUgYmVoaW5kLgoKVGVzdGVkIGluIFFFTVUgMTAuMCB3aXRo
IHZpcnRpby1ncHUtZ2wgKHZpcmdscmVuZGVyZXIgMS4xKSBvbgpkcm0tbWlzYy1maXhlcywgeDg2
XzY0IHdpdGggS0FTQU4gYW5kIGxvY2tkZXAsIHVzaW5nIGEgcmVwcm9kdWNlciB0aGF0CnJ1bnMg
YXMgYW4gdW5wcml2aWxlZ2VkIHVzZXIuIEl0IHN1Ym1pdHMgNTEyIGZlbmNlcyBvbiBhIHBvbGxl
ZCByaW5nCndpdGhvdXQgcmVhZGluZyB0aGUgZXZlbnRzLCB0aGVuIHJlcGVhdGVkbHkgcHV0cyBh
IDQgTWlCIG1lbWZkIG9uIGZkIDAKYW5kIHN1Ym1pdHMgb25jZSBtb3JlLiBXaXRob3V0IHRoaXMg
Y2hhbmdlIGV2ZXJ5IGZhaWxpbmcgc3VibWlzc2lvbgpmcmVlcyBmZCAwLCBhbmQgMzIgb2YgdGhl
bSBsZWFrZWQgMzIgZmlsZXMgYW5kIDEyOCBNaUIgb2Ygc2htZW0gdGhhdAp3ZXJlIHN0aWxsIGFs
bG9jYXRlZCBhZnRlciB0aGUgcHJvY2VzcyBoYWQgZXhpdGVkLiBXaXRoIHRoaXMgY2hhbmdlCnRo
ZSBzdWJtaXNzaW9ucyBzdGlsbCBmYWlsIHdpdGggLUVOT01FTSwgZmQgMCBpcyBsZWZ0IGFsb25l
IGFuZCBub3RoaW5nCmxlYWtzLiBPdXQtZmVuY2UgZmRzIGZyb20gVklSVEdQVV9FWEVDQlVGX0ZF
TkNFX0ZEX09VVCwgdGhlIGZlbmNlIGV2ZW50cwphbmQgbmV3IHN1Ym1pc3Npb25zIGFmdGVyIHRo
ZSBldmVudHMgaGF2ZSBiZWVuIHJlYWQgd29yayBhcyBiZWZvcmUuIE5vCm90aGVyIFZNTSB0aGFu
IFFFTVUgd2FzIHRlc3RlZC4KClNhc2hpa28gcG9pbnRlZCBvdXQgdGhlIGVhcmx5IHJldHVybiBw
cm9ibGVtIGluIGl0cyByZXZpZXcgb2YgdGhlCmZlbmNlIGFsbG9jYXRpb24gZml4IGZvciB0aGlz
IGZ1bmN0aW9uLiBUaGUgZXZlbnQgc3BhY2UgdHJpZ2dlciwgdGhlCnJlcHJvZHVjZXIsIHRoaXMg
Y2hhbmdlIGFuZCBpdHMgZGVzY3JpcHRpb24gd2VyZSB3b3JrZWQgb3V0IHdpdGggdGhlCmhlbHAg
b2YgYW4gQUkgY29kaW5nIGFzc2lzdGFudCAoQ2xhdWRlLCBjbGF1ZGUtbXl0aG9zLTUtMiBhbmQK
Y2xhdWRlLW9wdXMtNS01KSwgd2hpY2ggYWxzbyByYW4gdGhlIHRlc3RzIGFib3ZlLgoKUmVwb3J0
ZWQtYnk6IFNhc2hpa28gPHNhc2hpa28tYm90QGtlcm5lbC5vcmc+CkNsb3NlczogaHR0cHM6Ly9s
b3JlLmtlcm5lbC5vcmcvYWxsLzIwMjYwOTA5MDkyODA1LjUxMzVEMUYwMEEzRUBzbXRwLmtlcm5l
bC5vcmcvCkZpeGVzOiBlNDgxMmFiOGU2YjEgKCJkcm0vdmlydGlvOiBSZWZhY3RvciBhbmQgb3B0
aW1pemUgam9iIHN1Ym1pc3Npb24gY29kZSBwYXRoIikKQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5v
cmcKU2lnbmVkLW9mZi1ieTogU2FuZ2h5dW4gUGFyayA8ejJhZDBuYW1AZ21haWwuY29tPgotLS0K
IGRyaXZlcnMvZ3B1L2RybS92aXJ0aW8vdmlydGdwdV9zdWJtaXQuYyB8IDIgKy0KIDEgZmlsZSBj
aGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2RyaXZl
cnMvZ3B1L2RybS92aXJ0aW8vdmlydGdwdV9zdWJtaXQuYyBiL2RyaXZlcnMvZ3B1L2RybS92aXJ0
aW8vdmlydGdwdV9zdWJtaXQuYwppbmRleCAzZDM1MzI2ZGQ5Li40ZTMxOGNmYjAwIDEwMDY0NAot
LS0gYS9kcml2ZXJzL2dwdS9kcm0vdmlydGlvL3ZpcnRncHVfc3VibWl0LmMKKysrIGIvZHJpdmVy
cy9ncHUvZHJtL3ZpcnRpby92aXJ0Z3B1X3N1Ym1pdC5jCkBAIC0zNzksNiArMzc5LDcgQEAgc3Rh
dGljIGludCB2aXJ0aW9fZ3B1X2luaXRfc3VibWl0KHN0cnVjdCB2aXJ0aW9fZ3B1X3N1Ym1pdCAq
c3VibWl0LAogCWludCBlcnI7CiAKIAltZW1zZXQoc3VibWl0LCAwLCBzaXplb2YoKnN1Ym1pdCkp
OworCXN1Ym1pdC0+b3V0X2ZlbmNlX2ZkID0gLTE7CiAKIAlpZiAoKGV4YnVmLT5mbGFncyAmIFZJ
UlRHUFVfRVhFQ0JVRl9SSU5HX0lEWCkgJiYKIAkgICAgKHZmcHJpdi0+cmluZ19pZHhfbWFzayAm
IEJJVF9VTEwocmluZ19pZHgpKSkKQEAgLTQwOCw3ICs0MDksNiBAQCBzdGF0aWMgaW50IHZpcnRp
b19ncHVfaW5pdF9zdWJtaXQoc3RydWN0IHZpcnRpb19ncHVfc3VibWl0ICpzdWJtaXQsCiAJc3Vi
bWl0LT5vdXRfZmVuY2UgPSBvdXRfZmVuY2U7CiAJc3VibWl0LT5mZW5jZV9jdHggPSBmZW5jZV9j
dHg7CiAJc3VibWl0LT5yaW5nX2lkeCA9IHJpbmdfaWR4OwotCXN1Ym1pdC0+b3V0X2ZlbmNlX2Zk
ID0gLTE7CiAJc3VibWl0LT52ZnByaXYgPSB2ZnByaXY7CiAJc3VibWl0LT52Z2RldiA9IHZnZGV2
OwogCXN1Ym1pdC0+ZXhidWYgPSBleGJ1ZjsKCmJhc2UtY29tbWl0OiAxMGU2OTgxNjNlOTI0Nzlj
OTQ4MGRjNDU0YmU3OTZhNzEwZmM2YTQzCi0tIAoyLjQ3LjMKCg==
--0000000000004e5ee606621ddb89--
