Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32BF8606A335
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:09:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vk4nzyZd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5AC5710EC05;
	Wed, 30 Dec 2026 10:09:47 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2454710F303
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 14:26:26 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4eff3b8cf92so3555993f8f.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 06:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798554384; x=1799159184; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=U4wOXTuDCLKgrlAB7RY+1vOU+8BxXAfACYRhSdRM2bE=;
 b=Vk4nzyZdH78m7NxCJryCp4uVCzY8BlwLibP10SWv2WmZ4B6PaWL0Y2ZBZhHOy7D5Dd
 j31whuJ2IHsxIzAf4uVpIkcFTcKC9ma+0jVnHwLGKOAedmhQ1oS7+rpvBEHn/ZcAchlx
 mLa3BF7XeRytMfZmDpHSNS79iN8knlUsVgZ4gQRzavG4BB1Ha0NnumuK6PaYl2Hw5Ane
 YqUrKvBrKktU3A4WECvjhLhYNxBMsBZS4KXUayBRUwNKZFJLPVX6aet/LVlnAcS622w4
 le9+RhXz7v/SnUNTJaowDDhbBaCQZW7sHF1a3qXjl2bRIMM2LvEvmrafGa3tfojfMn8n
 ETCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798554384; x=1799159184;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=U4wOXTuDCLKgrlAB7RY+1vOU+8BxXAfACYRhSdRM2bE=;
 b=R8mn9Lo+XS1guIL34FTzXm1Lj5OpXeFRlA0gv6C2wmoQgEtvhD0mogMz7vjNgpBi+X
 BbOB9UbCLs3X24cpl+AbR+uAeuOl6F5YGPElWbbCYwumuJlkUz/BuEgNlHT100TQyF+P
 3dg5eoGtzE/AzqAOk+Zaplcaw2ZO/udfECroOhicE5Zo+PuvA8Lfr0XEnFa9tAJOOT71
 zHuPxdzQcyihG+hpSAqa2wk1+Id1ku2aM+4RGiNNxEqzQn5bSqTqkWwBapLB+KZw2B5T
 HxcqNLUrAJn/R/NyFARfkk3Zlx1fGbB4gkx2EHZe2saUdVq7ktFQDpc4/uv176rEzUsg
 EOiA==
X-Forwarded-Encrypted: i=1;
 AL+hErEV5wFw4l7RHEVjEFnEqBVSid7iG+f2IY+7W7RWw5HKkF4vlTDfP1M2R24fcSi5NYFup2jBNE6/ZnI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHl9a5us76tF7R94gfBJoCpK8Zjnar92inJATN5MTwe+ufpqExK
 ZRIf4lWkhKG28xO7Q5f6BBfGN+BnMgNMw29LpalsT97bmxMdFtRqUfhC
X-Gm-Gg: AZFdTZerFTwHOyRxQNE5XOLJerp8LqLESFvuqo3AMA8NDabjwXFaRczBQM3uEIy/org
 v4ySrVwmYK/Qao07s+itSiwXBMO0nHH4AFbN1hhiy3Wapy6ggHwD67c3rncruYGdAPACOoY/R2d
 d34BfJQI/n3lxxZtkalzXdFYQXIDrpALZ/eQUtv30+vAGchOUL5vgqTDAFik/ui8OGRw07ZxRMn
 6wX9+qKq5w4ElNWgpLuavGvux0MQ/w7yXeAR1vMB69fxCQOEYxBMZnzSov3ShLw5YZJek34EIuS
 Kr01+Dg5Qeg8qYPaqq7A397LQiRAL5ELuFx6cUeOFcURoVZe5plM/IssSbrvinLZLdfTEtcMURI
 EY/GdWSg630r3q04EgtJQVyiD1kLplwKxtPhsFd96C3w0BRqYONkkBXgDNj5PLd5OgL3c6MrbXV
 vGCz+XKixy00gvNqwSPok9daKstMI4KlhUR0if4OJp/O2coHGLiy3/4Gx3/JWodLEoGbntZQ6OP
 8F5IR+5QG2oyyZ51gfKwRXo4xJQ9wMVGhcM4fc/GjRM+t/y29gRrFyY8p5H/vzKWkcBTh77uGoY
 ihftbQ8sM4xYDJEyYILf1BYLRTp1hCd/W4D9x2pir3J4kfqhqN8lpOjqZzNZVCsho3G5bVKe1zx
 ueb00v04QQUCQqDJJ3PRcKd1F1b1YQOzUYgCAzv8N3UHX/aNnfjhCccFM4WNM+Tt3ewoe
X-Received: by 2002:a05:6000:1889:b0:4ef:b21f:b240 with SMTP id
 ffacd0b85a97d-4effe7bd1fbmr35636497f8f.40.1798554384214; 
 Tue, 29 Dec 2026 06:26:24 -0800 (PST)
Received: from bazzite.cable.virginm.net
 (cpc158825-hari22-2-0-cust258.20-2.cable.virginm.net. [86.18.133.3])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f14e68a5c3sm34622194f8f.3.2026.12.29.06.26.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 06:26:23 -0800 (PST)
From: David Melikidze <mezigore@gmail.com>
To: Stanislav Kinsburskii <skinsburskii@gmail.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, linux-mm@kvack.org,
 dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 regressions@lists.linux.dev
Subject: [REGRESSION] mm/hmm: faulting a never-touched shared shmem range is
 quadratic since hmm_range_fault_unlocked_timeout()
Date: Tue, 29 Dec 2026 14:26:05 +0000
Message-ID: <20261229142605.32508-1-mezigore@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 30 Dec 2026 10:08:35 +0000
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Since 7.3, binding never-faulted shmem (memfd, MAP_SHARED) pages as an xe
userptr takes time quadratic in the size. Mesa's ANV turns a Vulkan
host-pointer import (VK_EXT_external_memory_host) into such a bind; 172 MiB
take about 5 s on 7.3.9, while the same range takes 2 ms when it is
prefaulted first.

Hardware: Acer Predator Atlas 8, Intel Arc B390 (Panther Lake, 0xb082)
Kernel:   7.3.9 (Bazzite's 7.3.9-ogc2.1, the Open Gaming Collective kernel;
          its mm/hmm.c, mm/memory.c, mm/shmem.c, drm_gpusvm.c and
          xe_userptr.c are identical to stable v7.3.9)
Mesa:     26.3.3 and 27.0.0-devel (c3d4571); same numbers with both

vkAllocateMemory with VkImportMemoryHostPointerInfoEXT, timed alone:

  memfd, never faulted        16 MiB    58-165 ms
                              32 MiB   180-256 ms
                              64 MiB   702-890 ms
                             128 MiB  2771-2773 ms
                             172 MiB  4969-4979 ms
  memfd, MADV_POPULATE_WRITE 172 MiB    2.0-2.3 ms (madvise 33 ms)
    first                      1 GiB     13-18 ms (madvise 201 ms)
  memfd, written first       172 MiB    1.8-2.0 ms
  anonymous, never faulted    16 MiB    2.2 ms
                             172 MiB   23.5 ms (0.14 ms/MiB, linear)

128 -> 172 MiB is 1.34x the size and 1.79x the time. Another user measured
the same on the same GPU with Fedora's kernels: 172 MiB took 12.7 s on
7.3.3-200.fc44 and were linear (0.42 ms/MiB) on 7.2.15-200.fc44, also seen
on an Arc B580:
https://github.com/droogie/bbhost/issues/242
A third report has a perf profile (39 % hmm_vma_handle_pte, 28 %
vm_normal_page under xe_vma_userptr_pin_pages, Ubuntu 7.3.0-9):
https://github.com/Wooloomooloo2/bloodborne_pc_linux_intelArc/blob/main/docs/INTEL_ARC_PLAN.md

I have not bisected it and have no 7.2 kernel on this device. Reading
v7.3, the cause looks like the series that added
hmm_range_fault_unlocked_timeout()
(https://lore.kernel.org/20260723-hmm-v10-v11-8-c55b003a4b61@gmail.com):

  121170831228 ("mm/hmm: add hmm_range_fault_unlocked_timeout() for mmap
               lock-drop support")
  aa8543e66268 ("drm/gpusvm: use hmm_range_fault_unlocked_timeout() for
               range faults")

drm_gpusvm_get_pages(), which xe's userptr pin uses, now calls
hmm_range_fault_unlocked_timeout(). A write fault on a never-touched page
of a shared shmem mapping goes through do_shared_fault() and
fault_dirty_shared_page(), which drops mmap_lock for the dirty
accounting, so the fault returns with the lock dropped and
hmm_range_fault_locked() returns -EBUSY. The loop in
hmm_range_fault_unlocked_timeout() then takes the lock again and calls
hmm_range_fault_locked(), which starts with .last = range->start, so
every page already faulted is walked again: one walk of the whole range
per newly faulted 4 KiB page, about N^2/2 PTE visits. That fits the
numbers: about 5 ns per PTE visit at both 128 and 172 MiB. Anonymous
memory does not drop the lock (linear), and a prefaulted range needs no
faults (one walk). On 7.2 the range was faulted under the lock without
FAULT_FLAG_ALLOW_RETRY and the walk continued from where it stopped.

If that is right, every user of the helper is affected (drm_gpusvm, RDMA
ODP, nouveau), not only xe. Perhaps the walk could continue from where
it stopped when the notifier sequence is still valid after a fault that
only dropped the lock, and restart from range->start only after an
invalidation, as GUP does after VM_FAULT_COMPLETED.

Applications hit this hard: bbhost, which imports its memfd-backed game
memory this way (about 6.7 GB), never shows a first frame on 7.3; it now
prefaults with MADV_POPULATE_WRITE as a workaround.

The reproducer, a small Vulkan program, is below the signature
(gcc -O2 -o xe-userptr-probe xe-userptr-probe.c -lvulkan). I can test
a patch or a revert on this device.

#regzbot introduced: v7.2..v7.3

This report was prepared with an LLM coding assistant (opencode with
Claude Opus 5.5); I reviewed it and ran the measurements on the device.

Thanks,
David

---8<--- xe-userptr-probe.c ---8<---
// xe-userptr-probe: times Vulkan host-pointer imports (VK_EXT_external_memory_host) of memfd and anonymous
// memory, never touched, written first, or populated with MADV_POPULATE_WRITE first. On xe such an import
// becomes a userptr bind, so the time shows how the kernel pins the pages.
// Build: gcc -O2 -o xe-userptr-probe xe-userptr-probe.c /usr/lib64/libvulkan.so.1
// Usage: xe-userptr-probe [max fresh MiB, default 172]
#define _GNU_SOURCE
#include <vulkan/vulkan.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/utsname.h>
#include <time.h>
#include <unistd.h>

#ifndef MADV_POPULATE_WRITE
#define MADV_POPULATE_WRITE 23
#endif

static double now_ms(void)
{
	struct timespec ts;
	clock_gettime(CLOCK_MONOTONIC, &ts);
	return ts.tv_sec * 1e3 + ts.tv_nsec / 1e6;
}

#define CHECK(x) do { VkResult r_ = (x); if (r_ != VK_SUCCESS) { fprintf(stderr, "%s failed: %d\n", #x, r_); exit(1); } } while (0)

static VkDevice dev;
static VkPhysicalDevice phys;
static PFN_vkGetMemoryHostPointerPropertiesEXT get_host_props;

enum mode { MEMFD_FRESH, MEMFD_WRITTEN, MEMFD_POPULATE, ANON_FRESH };
static const char *mode_name[] = { "memfd, never faulted", "memfd, written first", "memfd, MADV_POPULATE_WRITE first",
				   "anonymous, never faulted" };

static void run(enum mode m, size_t mib)
{
	size_t size = mib << 20;
	int fd = -1;
	void *p;

	if (m == ANON_FRESH) {
		p = mmap(NULL, size, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
	} else {
		fd = memfd_create("xe-userptr-probe", 0);
		if (fd < 0 || ftruncate(fd, size) != 0) { perror("memfd"); exit(1); }
		p = mmap(NULL, size, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
	}
	if (p == MAP_FAILED) { perror("mmap"); exit(1); }

	double prep = 0;
	if (m == MEMFD_WRITTEN) {
		double t = now_ms();
		memset(p, 1, size);
		prep = now_ms() - t;
	} else if (m == MEMFD_POPULATE) {
		double t = now_ms();
		if (madvise(p, size, MADV_POPULATE_WRITE) != 0) { perror("madvise"); exit(1); }
		prep = now_ms() - t;
	}

	VkMemoryHostPointerPropertiesEXT hp = { .sType = VK_STRUCTURE_TYPE_MEMORY_HOST_POINTER_PROPERTIES_EXT };
	CHECK(get_host_props(dev, VK_EXTERNAL_MEMORY_HANDLE_TYPE_HOST_ALLOCATION_BIT_EXT, p, &hp));
	VkPhysicalDeviceMemoryProperties mp;
	vkGetPhysicalDeviceMemoryProperties(phys, &mp);
	uint32_t idx = UINT32_MAX;
	for (uint32_t i = 0; i < mp.memoryTypeCount; i++)
		if (hp.memoryTypeBits & (1u << i)) { idx = i; break; }
	if (idx == UINT32_MAX) { fprintf(stderr, "no memory type for the host pointer\n"); exit(1); }

	VkImportMemoryHostPointerInfoEXT imp = {
		.sType = VK_STRUCTURE_TYPE_IMPORT_MEMORY_HOST_POINTER_INFO_EXT,
		.handleType = VK_EXTERNAL_MEMORY_HANDLE_TYPE_HOST_ALLOCATION_BIT_EXT,
		.pHostPointer = p,
	};
	VkMemoryAllocateInfo mai = {
		.sType = VK_STRUCTURE_TYPE_MEMORY_ALLOCATE_INFO, .pNext = &imp,
		.allocationSize = size, .memoryTypeIndex = idx,
	};
	VkDeviceMemory mem;
	double t = now_ms();
	CHECK(vkAllocateMemory(dev, &mai, NULL, &mem));
	double import = now_ms() - t;
	vkFreeMemory(dev, mem, NULL);
	munmap(p, size);
	if (fd >= 0)
		close(fd);

	if (prep > 0)
		printf("%5zu MiB  %-34s import %9.1f ms   (prepare %.1f ms)  %6.3f ms/MiB\n", mib, mode_name[m], import, prep, import / mib);
	else
		printf("%5zu MiB  %-34s import %9.1f ms   %31s%6.3f ms/MiB\n", mib, mode_name[m], import, "", import / mib);
	fflush(stdout);
}

int main(int argc, char **argv)
{
	size_t max_fresh = argc > 1 ? strtoul(argv[1], NULL, 10) : 172;
	struct utsname u;
	uname(&u);

	VkApplicationInfo app = { .sType = VK_STRUCTURE_TYPE_APPLICATION_INFO, .apiVersion = VK_API_VERSION_1_3 };
	VkInstanceCreateInfo ici = { .sType = VK_STRUCTURE_TYPE_INSTANCE_CREATE_INFO, .pApplicationInfo = &app };
	VkInstance inst;
	CHECK(vkCreateInstance(&ici, NULL, &inst));
	uint32_t n = 8;
	VkPhysicalDevice devs[8];
	CHECK(vkEnumeratePhysicalDevices(inst, &n, devs));
	phys = VK_NULL_HANDLE;
	for (uint32_t i = 0; i < n; i++) {
		VkPhysicalDeviceProperties pr;
		vkGetPhysicalDeviceProperties(devs[i], &pr);
		if (pr.vendorID == 0x8086) { phys = devs[i]; break; }
	}
	if (!phys) { fprintf(stderr, "no Intel Vulkan device\n"); return 1; }

	VkPhysicalDeviceDriverProperties drv = { .sType = VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_DRIVER_PROPERTIES };
	VkPhysicalDeviceProperties2 pr2 = { .sType = VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_PROPERTIES_2, .pNext = &drv };
	vkGetPhysicalDeviceProperties2(phys, &pr2);
	printf("kernel %s, %s, %s %s\n", u.release, pr2.properties.deviceName, drv.driverName, drv.driverInfo);

	float prio = 1.0f;
	VkDeviceQueueCreateInfo qci = { .sType = VK_STRUCTURE_TYPE_DEVICE_QUEUE_CREATE_INFO, .queueFamilyIndex = 0,
					.queueCount = 1, .pQueuePriorities = &prio };
	const char *ext[] = { VK_EXT_EXTERNAL_MEMORY_HOST_EXTENSION_NAME };
	VkDeviceCreateInfo dci = { .sType = VK_STRUCTURE_TYPE_DEVICE_CREATE_INFO, .queueCreateInfoCount = 1,
				   .pQueueCreateInfos = &qci, .enabledExtensionCount = 1, .ppEnabledExtensionNames = ext };
	CHECK(vkCreateDevice(phys, &dci, NULL, &dev));
	get_host_props = (PFN_vkGetMemoryHostPointerPropertiesEXT)vkGetDeviceProcAddr(dev, "vkGetMemoryHostPointerPropertiesEXT");

	static const size_t fresh[] = { 16, 32, 64, 128, 172 };
	for (size_t i = 0; i < sizeof(fresh) / sizeof(fresh[0]); i++)
		if (fresh[i] <= max_fresh)
			run(MEMFD_FRESH, fresh[i]);
	run(MEMFD_WRITTEN, 172);
	run(MEMFD_POPULATE, 172);
	run(MEMFD_POPULATE, 1024);
	run(ANON_FRESH, 16);
	run(ANON_FRESH, 172);

	vkDestroyDevice(dev, NULL);
	vkDestroyInstance(inst, NULL);
	return 0;
}
